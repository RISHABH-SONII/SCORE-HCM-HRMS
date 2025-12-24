import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:score_hcm/network/response_models/login_response/login_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  TextEditingController companyCodeController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  // TextEditingController companyCodeController = TextEditingController(text: "dem10004");
  // TextEditingController usernameController = TextEditingController(text: "100100");
  // TextEditingController passwordController = TextEditingController(text: "Tatwamasi@2017");

  final Future<SharedPreferences> prefs = SharedPreferences.getInstance();
  var showPassword = false.obs;
  RxBool loading = false.obs;
  var firstIndexData = ''.obs;
  var secondIndexData = ''.obs;
  var thirdIndexData = ''.obs;
  var headerCookie;
  LoginResponse? loginResponse;
  //TextEditingController emailController = TextEditingController();



  void changeShowPasswordStatus() {
    showPassword.value = !showPassword.value;
  }


  // second new api

  Future<void> loginApi(String username, String password, String companyCode) async {

    final url = Uri.parse(ApiUrls.login(username, password, companyCode));

    try {
      http.Response response = await http.post(url);
      DialogHelper.dismissDialog();

      print("Response Status: ${response.statusCode}");

      // Extract cookie
      String? rawCookie = response.headers['set-cookie'];
      String sessionCookie = '';
      if (rawCookie != null) {
        sessionCookie = rawCookie.split(';').first;
        print("Session Cookie: $sessionCookie");
      }


      final decodedResponse = jsonDecode(response.body);
      final loginResponse2 = LoginResponse.fromJson(decodedResponse);
      final data = loginResponse2.data;
      final message = loginResponse2.message;
      final status = loginResponse2.success;


      if (response.statusCode == 200 && status == true && data != null) {
        loading.value = false;
        SnackbarHelper.showSnackbar(title: "Success", message: "Login Successful");
        print("response body ::: ${response.body}");
        loginResponse = LoginResponse.fromJson(json.decode(response.body));
        final data = loginResponse?.data;
        final message = loginResponse?.message;
        final status = loginResponse?.success;

        if(data != null){
          final storage = SecureStorage();

          await storage.writeSecureData("cookie", sessionCookie);
          await storage.writeSecureData("empCode", username);

          await storage.writeSecureData("isFencingApplicable", (data.isFencingApplicable ?? false).toString(),);
          await storage.writeSecureData("attendanceMode", (data.attendanceMode ?? false).toString(),);

          await storage.writeSecureData("employeeId", (data.employeeId ?? 0).toString(),);

          await storage.writeSecureData("isAttendanceExist", (data.isAttendanceExist ?? false).toString(),);
          await storage.writeSecureData("faceId", data.faceId?.content ?? "");
          await storage.writeSecureData("employeeEmailId", data.employeeEmailId ?? "");
          await storage.writeSecureData("isLocationEnable", (data.isLocationEnable ?? false).toString(),);

          await storage.writeSecureData("workLocationLatitude", data.workLocationLatitude ?? "");
          await storage.writeSecureData("companyName", data.companyName ?? "");
          await storage.writeSecureData("fencingRadius", (data.fencingRadius ?? 0).toString(),);
          await storage.writeSecureData("employeeName", data.employeeName ?? "");
          await storage.writeSecureData("faceIdRegistered", (data.faceIdRegistered ?? false).toString(),);
          await storage.writeSecureData("trackingApplicable", (data.trackingApplicable ?? false).toString(),);

          await storage.writeSecureData("workLocationLongitude", data.workLocationLongitude ?? "");
          await storage.writeSecureData("trackingEndTime", data.trackingEndTime ?? "");
          await storage.writeSecureData("employeeImage", data.employeeImage ?? "");
          await storage.writeSecureData("isCompanyAdmin", (data.isCompanyAdmin ?? false).toString(),);
          await storage.writeSecureData("faceIdApplicable", (data.faceIdApplicable ?? false).toString(),);
          await storage.writeSecureData("companyLogo", data.companyLogo ?? "");
          await storage.writeSecureData("trackingInterval", data.trackingInterval ?? "0");
          await storage.writeSecureData("banner", data.banners?.first.banner ?? "");
          await storage.writeSecureData("bannerTitle", data.banners?.first.title ?? "");

          await storage.writeSecureData("message", message ?? "");
          await storage.writeSecureData("statusCode", (status ?? false).toString(),);
          print("printing when assigned :: ${(await storage.readSecureData("isLocationEnable")) == "true"}");
        }

        Get.offAllNamed(Routes.homeScreen);
      } else {
        loading.value = false;
        SnackbarHelper.showSnackbar(
            title: "Error",
            message: "Login Failed: ${response.body}}"
        );
        Get.snackbar("Error", "Login Failed: ${response.body}");
        print("Error response: ${response.body}");
      }
    } catch (e) {
      loading.value = false;
      DialogHelper.dismissDialog();
      print("Error: $e");
      Get.snackbar("Error", "Something went wrong. Please try again.");
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
