import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../network/response_models/login_response/login_response.dart';

class LoginController extends GetxController {
  // TextEditingController companyCodeController = TextEditingController(text: "sat10126");
  // TextEditingController usernameController = TextEditingController(text: "100100");
  // TextEditingController passwordController = TextEditingController(text: "SK0re@3456");
  TextEditingController companyCodeController = TextEditingController(text: "dem10004");
  TextEditingController usernameController = TextEditingController(text: "100100");
  TextEditingController passwordController = TextEditingController(text: "Tatwamasi@2017");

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

      if (response.statusCode == 200 && response.statusCode != false) {
        loading.value = false;
        SnackbarHelper.showSnackbar(title: "Success", message: "Login Successful");
        print("response body ::: ${response.body}");
        loginResponse = LoginResponse.fromJson(json.decode(response.body));
        print("response body 2 ::: ${response.body}");
        await SecureStorage().writeSecureData("cookie", sessionCookie);

        Get.offAllNamed('/homeScreen', arguments: {
          "response": loginResponse?.data,
          "cookie": sessionCookie,
          "empCode":username,
        });
      } else {
        loading.value = false;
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
