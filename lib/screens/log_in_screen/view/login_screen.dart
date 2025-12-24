import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'package:score_hcm/utils/dialog_helper.dart';

import '../../../utils/snackbar_helper.dart';
import '../controller/login_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController loginController = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            // Gradient background
            Container(
              width: double.infinity,
              // height: 337,
              decoration: const BoxDecoration(
                gradient: SweepGradient(
                  center: FractionalOffset(0.5186, 1.0),
                  startAngle: 3 * 3.14159 / 2, // 270 degrees in radians
                  stops: [0, 0.525, 0.76, 0.98, 1],
                  colors: [
                    Color(0xFF3B31A1), // #3B31A1
                    Color(0xFF6E44CA), // #6E44CA
                    Color(0xFF44359E), // #44359E
                    Color(0xFF44359E), // #44359E
                    Color(0xFF3B31A1), // #3B31A1
                  ],
                ),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 80),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      "HR MOBILE APPLICATION",
                      style: AppFonts.Montserrat.copyWith(
                          color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            ),

            // Content below the gradient
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 660,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 25.0),
                              child: Center(
                                child: Image.asset(
                                  "assets/images/logo.png",
                                  height: 100,
                                ),
                              ),
                            ),
                            Center(
                              child: Text(
                                'Welcome',
                                style: AppFonts.Montserrat.copyWith(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xff4B4C4C),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),
                        // Company Code Field
                        TextField(
                          controller: loginController.companyCodeController,
                          decoration: InputDecoration(
                            labelText: 'Company Code',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Image.asset(
                                "assets/images/multi.png",
                                width: 2,
                                height: 2,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Username Field
                        TextField(
                          controller: loginController.usernameController,
                          decoration: InputDecoration(
                            labelText: 'Username',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Image.asset(
                                "assets/images/user.png",
                                width: 2,
                                height: 2,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Password Field
                        Obx(
                          () => TextField(
                            controller: loginController.passwordController,
                            obscureText: loginController.showPassword.value,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Image.asset(
                                  "assets/images/lock.png",
                                  width: 2,
                                  height: 2,
                                ),
                              ),
                              suffixIcon: IconButton(
                                icon: Padding(
                                  padding: const EdgeInsets.only(left: 10, right: 10.0),
                                  child: Icon(
                                    loginController.showPassword.value
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: const Color(0xffA3A3A3),
                                  ),
                                ),
                                onPressed: loginController.changeShowPasswordStatus,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 26),
                        // Login Button
                        GestureDetector(
                          onTap: () {
                            final companyCode =
                                loginController.companyCodeController.text.trim();
                            final username =
                                loginController.usernameController.text.trim();
                            final password =
                                loginController.passwordController.text.trim();

                            if (companyCode.isEmpty ||
                                username.isEmpty ||
                                password.isEmpty) {
                              SnackbarHelper.showSnackbar(
                                  title: "Error", message: "Fill Details");
                            } else {
                              DialogHelper.showLoading();
                              loginController.loginApi(username, password, companyCode);
                              print("calling method");
                            }
                          },
                          child: Container(
                            width: 226,
                            height: 51,
                            decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF6540C3), // #6540C3
                                    Color(0xFF3E30A2), // #3E30A2
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(30)),
                            child: Center(
                              child: Text(
                                "LogIn",
                                style: AppFonts.Montserrat.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 20,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Register & Forgot Password
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // TextButton(
                            //   onPressed: () {},
                            //   child: Text(
                            //     'Register',
                            //     style: AppFonts.Montserrat.copyWith(fontWeight: FontWeight.w500, fontSize: 18, color: Color(0xff4B4C4C)),
                            //   ),
                            // ),
                            // TextButton(
                            //   onPressed: () {},
                            //   child: Text(
                            //     'Forgot Password?',
                            //     style: AppFonts.Montserrat.copyWith(
                            //         fontWeight: FontWeight.w500,
                            //         fontSize: 18,
                            //         decoration: TextDecoration.underline,
                            //         // Adds underline to the text
                            //
                            //         color: const Color(0xff4B4C4C)),
                            //   ),
                            // ),
                          ],
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Container(
                                height: 2,
                                color: Colors.grey,
                              )),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                'Powered By',
                                style: AppFonts.Montserrat.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: const Color(0xff4B4C4C),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                  child: Container(
                                height: 2,
                                color: Colors.grey,
                              ))
                            ],
                          ),
                        ),
                        // Footer
                        // Image.network(
                        //   'https://via.placeholder.com/150', // Replace with your logo URL
                        //   height: 50,
                        // ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25.0),
                          child: Image.asset(
                            "assets/images/bottomlogo.png",
                            height: 100,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
