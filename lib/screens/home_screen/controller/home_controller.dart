import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:score_hcm/face/face_reco.dart';
import 'package:score_hcm/network/response_models/out_punch_response/out_punch_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/screens/home_screen/attendance_service/attendance_service.dart';
import 'package:score_hcm/screens/home_screen/facesdk_service/facesdk_service.dart';
import 'package:score_hcm/screens/home_screen/location_service/location_service.dart';
import 'package:score_hcm/screens/home_screen/model/person.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/permission_service.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';

import '../../../../network/response_models/login_response/login_response.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  final LocationService _locationService = LocationService();
  final AttendanceService _attendanceService = AttendanceService();
  final FaceSDKService _faceSDKService = FaceSDKService();

  final ScrollController scrollController = ScrollController();
  final ScrollController scrollControllerotwo = ScrollController();

  final SecureStorage _secureStorage = SecureStorage();

  OutPunchResponse? punchOutResponse;
  RxList<PunchOutData> punchOutData = <PunchOutData>[].obs;

  // home controller related
  RxBool isFencingApplicable = false.obs;
  RxBool isAttendanceMode = false.obs;
  RxInt employeeId = 0.obs;
  RxBool isAttendanceExist = false.obs;

  RxList<Person> personList = <Person>[].obs;
  RxBool isLoading = false.obs;
  Data? data;

  // String message = "";
  RxBool inFencing = false.obs;
  RxString empMail = "".obs;
  RxBool isLocationEnable = false.obs;
  RxDouble officeLat = 0.0.obs;
  RxString comName = "".obs;
  RxInt fencingRadius = 0.obs;
  RxString empName = "".obs;
  RxString empCode = "".obs;
  RxString logoImage = "".obs;
  RxBool trackingApplicable = false.obs;
  RxDouble officeLong = 0.0.obs;
  RxString punchOutTime = "".obs;
  RxString empImage = "".obs;
  RxBool isCompanyAdmin = false.obs;
  RxString companyLogo = "".obs;
  RxBool isFaceIdApplicable = false.obs;
  RxBool isFaceIdRegistered = false.obs;
  RxString faceIdImage = "".obs;
  RxString trackingInterval = "".obs;

  // // double officeLatt = 22.7475730;
  // // double officeLongg = 75.8963763;

  //local
  RxBool showDialogue = false.obs;
  RxString faceStatus = "".obs;
  RxString faceName = "".obs;
  RxString attendanceMessage = "".obs;
  RxString attendanceStatus = "".obs;
  String message = "";

  @override
  void onInit() async {
    super.onInit();
    await valueAssigner();
    await evaluateLocation();
    await _faceSDKService.initFaceSDK();
    await _checkAndRequestPermissions();
  }

  void handleNavigationArguments() {
    final args = Get.arguments;
    if (args != null && args['faceStatus'] != null && args['name'] != null) {
      faceStatus.value = args['faceStatus'];
      faceName.value = args['name'];
      attendanceMessage.value = args['attendanceMessage'] ?? "";
      attendanceStatus.value = args['attendanceStatus'] ?? "";
      Future.delayed(const Duration(milliseconds: 500), () {
        showDialogue.value = true;
      });
    }
  }

  Future<void> _checkAndRequestPermissions() async {
    try {
      final granted = await PermissionService.requestAllRequiredPermissions();
      if (!granted) {
        SnackbarHelper.showSnackbar(
          title: "Permissions Required",
          message:
              "Please enable camera and location permissions in app settings",
        );
      }
    } catch (e) {
      SnackbarHelper.showSnackbar(
        title: "Error",
        message: "Failed to request permissions: ${e.toString()}",
      );
    }
  }

  Future<void> valueAssigner() async {
    final storage = SecureStorage();
    isFencingApplicable.value =
        (await storage.readSecureData("isFencingApplicable")) == "true";
    isAttendanceMode.value =
        (await storage.readSecureData("attendanceMode")) == "true";

    employeeId.value =
        int.tryParse(await storage.readSecureData("employeeId") ?? 0) ?? 0;

    isAttendanceExist.value =
        (await storage.readSecureData("isAttendanceExist")) == "true";
    faceIdImage.value = await storage.readSecureData("faceId") ?? "";
    empMail.value = await storage.readSecureData("employeeEmailId") ?? "";
    isLocationEnable.value =
        (await storage.readSecureData("isLocationEnable")) == "true";
    print(
        "printing when assigned in homecontroller :: ${isLocationEnable.value}");
    officeLat.value = double.tryParse(
            await storage.readSecureData("workLocationLatitude") ?? "0.0") ??
        0.0;
    // officeLat.value = 22.7475730;

    comName.value = await storage.readSecureData("companyName") ?? "";
    fencingRadius.value =
        int.tryParse(await storage.readSecureData("fencingRadius") ?? "0") ?? 0;
    empName.value = await storage.readSecureData("employeeName") ?? "";
    isFaceIdRegistered.value =
        (await storage.readSecureData("faceIdRegistered")) == "true";
    trackingApplicable.value =
        (await storage.readSecureData("trackingApplicable")) == "true";

    officeLong.value = double.tryParse(
            await storage.readSecureData("workLocationLongitude") ?? "0.0") ??
        0.0;
    // officeLong.value = 75.8963763;
    punchOutTime.value = await storage.readSecureData("trackingEndTime") ?? "";
    empImage.value = await storage.readSecureData("employeeImage") ?? "";
    isCompanyAdmin.value =
        (await storage.readSecureData("isCompanyAdmin")) == "true";
    isFaceIdApplicable.value =
        (await storage.readSecureData("faceIdApplicable")) == "true";
    logoImage.value = await storage.readSecureData("companyLogo") ?? "";
    trackingInterval.value =
        await storage.readSecureData("trackingInterval") ?? "";
    empCode.value = await storage.readSecureData("empCode") ?? "";

    print(
        "values assigned ::: ${isFaceIdApplicable.value} ${isFaceIdRegistered.value} ${faceIdImage.value}");
  }

  Future<void> evaluateLocation() async {
    print("isLocationEnable ::: ${isLocationEnable.value}");
    if (isLocationEnable.value) {
      final result = await _locationService.checkLocation(
        isFencingApplicable: isFencingApplicable.value,
        officeLat: officeLat.value,
        officeLong: officeLong.value,
        fencingRadius: fencingRadius.value,
      );
      inFencing.value = result["inFencing"];
      message = result["message"];
    }
  }

  void scrollForward() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.offset + 100,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void scrollForwardTwo() {
    if (scrollController.hasClients) {
      scrollControllerotwo.animateTo(
        scrollControllerotwo.offset + 100,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> loadFaceDataFromApi() async {
    try {
      // convert base64 Image to bytes
      final faceBytes = base64.decode(faceIdImage.value);

      //extract faceTemplates using FaceSdk
      final faces = await _faceSDKService.extractFacesFromBytes(faceBytes);

      if (faces.isNotEmpty) {
        personList.value = [
          Person(
            name: empName.value,
            faceJpg: faces[0]['faceJpg'],
            templates: faces[0]['templates'],
          )
        ];
        personList.forEach((person) {
          print(
              "Person data :::${person.faceJpg} ${person.name} ${person.templates}");
        });
      }
    } catch (e) {
      print("Error loading face from API : $e");
    }
  }

  Future<void> enrollPerson(BuildContext context) async {
    // show not applicable message
    if (!isFaceIdApplicable.value) {
      Fluttertoast.showToast(msg: "Face Id not applicable");
      return;
    }

    // register if not registered
    else if (!isFaceIdRegistered.value) {
      final newPersons = await _faceSDKService
          .enrollFromUserInput(); // TODO remove askName method
      if (newPersons.isEmpty) return;

      try {
        final faceImage = base64.encode(newPersons[0].faceJpg);

        final isRegistered = await _faceSDKService.registerFaceApi(faceImage);

        if (isRegistered) {
          //Update local state
          isFaceIdRegistered.value = true;
          personList.value = newPersons;

          Fluttertoast.showToast(msg: "Face registered successfully!");
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => FaceRecognitionView(
                personList: personList,
                inFencing: inFencing.value,
                isFencingApplicable: isFencingApplicable.value,
                isLocationEnabled: isLocationEnable.value,
              ),
            ),
          );
        }
      } catch (e) {
        Fluttertoast.showToast(msg: "Failed to register face: $e");
        personList.value = [];
        isFaceIdRegistered.value = false;
        faceIdImage.value = "";
      }
    }

    // fetch registered data and add into person list and navigate to recognition page
    else {
      await loadFaceDataFromApi();
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (BuildContext context) => FaceRecognitionView(
            personList: personList,
            inFencing: inFencing.value,
            isFencingApplicable: isFencingApplicable.value,
            isLocationEnabled: isLocationEnable.value,
          ),
        ),
      );
    }
  }

  Future<void> markAttendance() async {
    await _attendanceService.markAttendance(
        inFencing: inFencing.value,
        isFencingApplicable: isFencingApplicable.value,
        isLocationEnabled: isLocationEnable.value);
  }

  Future<void> punchOut() async {
    try {
      final cookie = await _secureStorage.readSecureData("cookie");
      if (cookie == null || cookie.isEmpty) {
        await _handleError("Authentication cookie not found");
        return;
      }

      final deviceData = await _locationService
          .getLatLongAndIMEI()
          .timeout(const Duration(seconds: 10));

      final body = await _prepareRequestBody(
        isLocationEnabled: isLocationEnable.value,
        isFencingApplicable: isFencingApplicable.value,
        inFencing: inFencing.value,
        deviceData: deviceData,
      );

      DialogHelper.showLoading();

      final response = await http
          .post(
            Uri.parse(ApiUrls.punchOut),
            headers: {
              "Cookie": cookie,
              "Content-Type": "application/json",
            },
            body: body,
          )
          .timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        await _handleError("Failed to punch-out : HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"] ?? "No Message From Server";
      final status = json["success"]?.toString() == "true";
      if (status) {
        punchOutResponse = OutPunchResponse.fromJson(json);
        SnackbarHelper.showSnackbar(title: "Success", message: message);
      } else {
        // Get.back();
        await _handleError(message);
      }
    } on TimeoutException {
      await _handleError("Requested timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      _handleError("Something went wrong: ${e.toString()}");
    }
  }

  Future<String> _prepareRequestBody({
    required bool isLocationEnabled,
    required bool isFencingApplicable,
    required bool inFencing,
    required Map<String, dynamic> deviceData,
  }) async {
    final latitude = deviceData['latitude'];
    final longitude = deviceData['longitude'];
    final imei = deviceData['imei'] ?? 'unknown';
    final location = deviceData['location'] ?? 'LiveLocation';

    final body = {
      'imei': imei,
      'location': location,
    };

    if (isLocationEnabled) {
      // Validate coordinates
      if (latitude == null || longitude == null) {
        SnackbarHelper.showSnackbar(
            title: "Location status", message: "Invalid location coordinates");
      }
      body['Coordinates'] = "$latitude, $longitude";
      body["inFencing"] = isFencingApplicable ? inFencing : true;
    } else {
      body["Coordinates"] = "NoCoordinates";
      body["inFencing"] = true;
    }
    return jsonEncode(body);
  }

  Future<void> logOut() async {
    try{
      final cookie = await _secureStorage.readSecureData("cookie");
      if(cookie == null || cookie.isEmpty){
        await _handleError("Authentication cookie not found");
        return;
      }

      DialogHelper.showLoading();

      final response = await http.post(
        Uri.parse(ApiUrls.logOut),
        headers: {
          "Cookie" : cookie,
        },
      );

      DialogHelper.dismissDialog();

      if(response.statusCode != 200){
        await _handleError("Failed to punch-out : HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"] ?? "No Message From Server";
      final status = json["success"]?.toString() == "true";

      if(status){
        _secureStorage.deleteAllData();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
        Get.offAllNamed(Routes.login);
      }
      else{
        await _handleError(message);
      }
    }on TimeoutException {
      await _handleError("Request timed out");
    }on http.ClientException catch(e) {
      await _handleError("Network Error : ${e.message}");
    }on FormatException {
      await _handleError("Invalid server response");
    }catch (e) {
      await _handleError("Something went wrong : ${e.toString()}");
    }
  }

  Future<void> _handleError(String error) async {
    SnackbarHelper.showSnackbar(title: "Failed", message: error);
  }
}
