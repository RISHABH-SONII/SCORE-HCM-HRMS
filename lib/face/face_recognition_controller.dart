import 'dart:typed_data';
import 'package:facesdk_plugin/facedetection_interface.dart';
import 'package:facesdk_plugin/facesdk_plugin.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/screens/home_screen/attendance_service/attendance_service.dart';
import 'package:score_hcm/screens/home_screen/model/person.dart';

import 'package:score_hcm/secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FaceRecognitionController extends GetxController {
  final AttendanceService _attendanceService = AttendanceService();
  final _facesdkPlugin = FacesdkPlugin();
  final FlutterTts _flutterTts = FlutterTts();

  FaceDetectionViewController? faceDetectionViewController;
  List<Person> personList = [];

  // Reactive states
  RxBool faceMismatchNotified = false.obs;
  RxDouble livenessThreshold = 0.0.obs;
  RxDouble identifyThreshold = 0.0.obs;
  RxBool recognized = false.obs;
  RxString identifiedName = "".obs;
  RxString identifiedSimilarity = "".obs;
  RxString identifiedLiveness = "".obs;
  RxString identifiedYaw = "".obs;
  RxString identifiedRoll = "".obs;
  RxString identifiedPitch = "".obs;
  RxBool isNavigated = false.obs;

  var identifiedFace;
  var enrolledFace;
  var cameraLens;
  RxList<dynamic> faces = <dynamic>[].obs;

  @override
  void onInit() async {
    super.onInit();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    livenessThreshold.value =
        double.tryParse(prefs.getString("liveness_threshold") ?? "0.7") ?? 0.7;
    identifyThreshold.value =
        double.tryParse(prefs.getString("identify_threshold") ?? "0.8") ?? 0.8;
  }

  Future<void> faceRecognitionStart() async {
    faces.value = [];
    recognized.value = false;
    isNavigated.value = false;
    faceMismatchNotified.value = false;

    final prefs = await SharedPreferences.getInstance();
    cameraLens = prefs.getInt("camera_lens") ?? 1;

    await faceDetectionViewController?.startCamera(cameraLens!);
  }

  Future<void> onFaceDetected(
    List<dynamic> detectedFaces, {
    required bool isLocationenabled,
    required bool isFencingapplicable,
    required bool inFencingradius,
  }) async
  {
    if (recognized.value == true) return;
    try {
      final validFaces = detectedFaces.where((face) {
        return face != null &&
            face['x1'] != null &&
            face['y1'] != null &&
            face['x2'] != null &&
            face['y2'] != null &&
            face['frameWidth'] != null &&
            face['frameHeight'] != null &&
            face['liveness'] != null;
      }).map((face) {
        return {
          'x1': face['x1'].toDouble(),
          'y1': face['y1'].toDouble(),
          'x2': face['x2'].toDouble(),
          'y2': face['y2'].toDouble(),
          'frameWidth': face['frameWidth'].toDouble(),
          'frameHeight': face['frameHeight'].toDouble(),
          'liveness': face['liveness'].toDouble(),
          'templates': face['templates'] ?? [],
          'faceJpg': face['faceJpg'],
        };
      }).toList();

      faces.value = validFaces;

      if (faces.isEmpty) {
        print('No valid faces detected');
        return;
      }

      bool isRecognized = false;
      double maxSimilarity = -1;
      String maxSimilarityName = "";
      double maxLiveness = -1;
      double maxYaw = -1;
      double maxRoll = -1;
      double maxPitch = -1;
      var enrolled_Face, identified_Face;

      var face = faces.first;
      for (var person in personList) {
        Uint8List faceTemplates = Uint8List.fromList(face['templates']);
        Uint8List personTemplates = Uint8List.fromList(person.templates);

        double similarity = await _facesdkPlugin.similarityCalculation(
                faceTemplates, personTemplates) ??
            -1;

        if (maxSimilarity < similarity) {
          maxSimilarity = similarity;
          maxSimilarityName = person.name;
          maxLiveness = face['liveness'];
          maxYaw = face['yaw'] ?? 0;
          maxRoll = face['roll'] ?? 0;
          maxPitch = face['pitch'] ?? 0;
          identified_Face = face['faceJpg'];
          enrolled_Face = person.faceJpg;
        }

        if (maxSimilarity > identifyThreshold.value &&
            maxLiveness > livenessThreshold.value) {
          isRecognized = true;
        }
      }

      await Future.delayed(const Duration(milliseconds: 100));

      recognized.value = isRecognized;
      identifiedName.value = maxSimilarityName;
      identifiedSimilarity.value = maxSimilarity.toString();
      identifiedLiveness.value = maxLiveness.toString();
      identifiedYaw.value = maxYaw.toString();
      identifiedRoll.value = maxRoll.toString();
      identifiedPitch.value = maxPitch.toString();
      enrolledFace = enrolled_Face;
      identifiedFace = identified_Face;

      if (isRecognized) {
        if (isNavigated.value) return;
        isNavigated.value = true;

        await _attendanceService.markAttendance(
            isLocationEnabled: isLocationenabled,
            isFencingApplicable: isFencingapplicable,
            inFencing: inFencingradius);

        final message =
            await SecureStorage().readSecureData("attendancePunchMessage");
        final status = await SecureStorage().readSecureData("attendancePunchStatus");
        await _flutterTts.speak("$message Mr. $maxSimilarityName");



        faces.value = [];

        faceMismatchNotified.value = false;

        Get.offNamed(Routes.homeScreen,arguments: {
            'faceStatus': 'success',
            'name': maxSimilarityName,
            'attendanceMessage' : "$message",
            'attendanceStatus': '$status',
        });

        Future.delayed(const Duration(seconds: 1), () {
          faceDetectionViewController?.stopCamera();
        });

        Get.delete<FaceRecognitionController>();

      } else if (!faceMismatchNotified.value) {
        faceMismatchNotified.value = true;
        if (isNavigated.value) return;
        isNavigated.value = true;
        await _flutterTts
            .speak("Attendance punching failed due to Face mismatch.");

        Get.offNamed(Routes.homeScreen,arguments: {
            'faceStatus': 'mismatch',
            'name': 'N/A',
            'attendanceMessage' : "N/A",
            'attendanceStatus': 'N/A',
        });
        Future.delayed(const Duration(seconds: 1), () {
          faceDetectionViewController?.stopCamera();
        });
        Get.delete<FaceRecognitionController>();
      }
    } catch (e) {
      print('Face detection error: $e');
      await faceDetectionViewController?.stopCamera();
      Get.delete<FaceRecognitionController>();
    }
  }

  void retryFaceRecognition() {
    faceMismatchNotified.value = false;
    faceRecognitionStart();
  }

  void goBackToHome() {
    faceDetectionViewController?.stopCamera();
    Get.offAllNamed(Routes.homeScreen);
  }

  Future<void> initializeFaceDetectionPlatform(
      int id, FaceDetectionInterface interface) async {
    final prefs = await SharedPreferences.getInstance();
    final livenessLevel = prefs.getInt("liveness_level") ?? 0;
    cameraLens = prefs.getInt("camera_lens") ?? 1;

    faceDetectionViewController = FaceDetectionViewController(id, interface);
    await faceDetectionViewController?.initHandler();

    await _facesdkPlugin.setParam({'check_liveness_level': livenessLevel});
    await faceDetectionViewController?.startCamera(cameraLens!);
  }
}
