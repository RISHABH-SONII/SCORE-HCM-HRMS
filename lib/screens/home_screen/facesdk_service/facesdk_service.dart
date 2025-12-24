import 'dart:convert';
import 'dart:io';
import 'package:facesdk_plugin/facesdk_plugin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_exif_rotation/flutter_exif_rotation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/screens/home_screen/model/person.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:http/http.dart' as http;

class FaceSDKService {
  final _plugin = FacesdkPlugin();
  static const String androidActivationKey =
      "j63rQnZifPT82LEDGFa+wzorKx+M55JQlNr+S0bFfvMULrNYt+UEWIsa11V/Wk1bU9Srti0/FQqp"
      "UczeCxFtiEcABmZGuTzNd27XnwXHUSIMaFOkrpNyNE4MHb7HBm5kU/0J/SAMfybICCWyFajuZ4fL"
      "agozJV5DPKj22oFVaueWMjO/9fMvcps4u1AIiHH2rjP4mEYfiAE8nhHBa1Ou3u/WkXj6jdDafyJo"
      "AFtQHYJYKDU+hcbtCZ3P1f8y1JB5JxOf92ItK4euAt6/OFG9jGfKpo/Fs2mAgwxH3HoWMLJQ16Iy"
      "u2K6boMyDxRQtBJFTiktuJ+ltlay+dVqIi3Jpg==";

  static const String iosActivationKey =
      "nWsdDhTp12Ay5yAm4cHGqx2rfEv0U+Wyq/tDPopH2yz6RqyKmRU+eovPeDcAp3T3IJJYm2LbPSEz"
      "+e+YlQ4hz+1n8BNlh2gHo+UTVll40OEWkZ0VyxkhszsKN+3UIdNXGaQ6QL0lQunTwfamWuDNx7Ss"
      "efK/3IojqJAF0Bv7spdll3sfhE1IO/m7OyDcrbl5hkT9pFhFA/iCGARcCuCLk4A6r3mLkK57be4r"
      "T52DKtyutnu0PDTzPeaOVZRJdF0eifYXNvhE41CLGiAWwfjqOQOHfKdunXMDqF17s+LFLWwkeNAD"
      "PKMT+F/kRCjnTcC8WPX3bgNzyUBGsFw9fcneKA==";

  Future<void> initFaceSDK() async {
    int result = Platform.isAndroid
        ? await _plugin.setActivation(androidActivationKey) ?? -1
        : await _plugin.setActivation(iosActivationKey) ?? -1;
    if (result == 0) {
      await _plugin.init();
    }
  }

  Future<List<Map<String, dynamic>>> extractFacesFromBytes(List<int> imageBytes) async {
    try {
      // Save bytes to temporary file
      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/temp_face.jpg');
      await tempFile.writeAsBytes(imageBytes);

      // Extract faces and cast the result properly
      final result = await _plugin.extractFaces(tempFile.path);

      return (result as List)
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();

    } catch (e) {
      print('Error extracting faces from bytes: $e');
      return [];
    }
  }

  Future<bool> registerFaceApi(String faceImage) async {
    try {
      DialogHelper.showLoading();
      final url = Uri.parse(ApiUrls.registerFaceIdRequest);
      final cookie = await SecureStorage().readSecureData("cookie");

      // Convert base64 string to bytes
      final imageBytes = base64Decode(faceImage);
      final request = http.MultipartRequest('POST', url);

      request.headers['Cookie'] = cookie ?? '';

      request.files.add(
        http.MultipartFile.fromBytes(
          'file', // this should match what the API expects (could be 'image')
          imageBytes,
          filename: 'face.jpg',
          contentType: MediaType('image', 'jpeg'), // requires import from `http_parser`
        ),
      );

      final response = await http.Response.fromStream(await request.send());

      print('Response: ${response.statusCode}');
      print('Body: ${response.body}');

      return response.statusCode == 200;
    } catch (e) {
      print("Error: $e");
      return false;
    }finally{
      DialogHelper.dismissDialog();
    }
  }

  // Utils code

  Future<List<Person>> enrollFromUserInput() async {
    final picker = ImagePicker();
    final source = await _selectSource();
    if (source == null) return [];

    final XFile? image = await picker.pickImage(source: source);
    if (image == null) return [];

    DialogHelper.showLoading();
    final rotatedImage =
    await FlutterExifRotation.rotateImage(path: image.path);
    final faces = await _plugin.extractFaces(rotatedImage.path);
    DialogHelper.dismissDialog();

    if (faces.isEmpty) {
      Fluttertoast.showToast(msg: "No face detected.");
      return [];
    }

    final name = await _askName();
    if (name == null || name.isEmpty) {
      Fluttertoast.showToast(msg: "Enrollment Canceled: No name provided.");
      return [];
    }

    return faces
        .map<Person>((face) => Person(
      name: name.trim(),
      faceJpg: face['faceJpg'],
      templates: face['templates'],
    ))
        .toList();
  }

  Future<ImageSource?> _selectSource() async {
    return await showDialog<ImageSource>(
      context: Get.context!,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Select Source"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, ImageSource.camera),
              child: const Text("Camera")),
          TextButton(
              onPressed: () => Navigator.pop(ctx, ImageSource.gallery),
              child: const Text("Gallery")),
        ],
      ),
    );
  }

  Future<String?> _askName() async {
    final controller = TextEditingController();
    return await showDialog<String>(
      context: Get.context!,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Enter Name"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          TextButton(
              onPressed: () => Navigator.pop(ctx, controller.text),
              child: const Text("OK")),
        ],
      ),
    );
  }

}
