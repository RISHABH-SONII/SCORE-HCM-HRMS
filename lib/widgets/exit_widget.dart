import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:score_hcm/routes/app_pages.dart';
import '../secure_storage.dart';

class ExitDialogScreen extends StatelessWidget {
  final bool isExitDialog; // Add a parameter to determine the dialog type

  ExitDialogScreen({required this.isExitDialog});
  @override
  Widget build(BuildContext context) {
    String message = isExitDialog == true
        ? "Are you sure want to exit?"
        : "Are you sure want to log out?";
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Align(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 50),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(0, 3),
                      spreadRadius: 0.5,
                      color: Color(0xFF6540C3)),
                ],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  Divider(
                    color: Colors.white,
                    thickness: 1,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 50,
                          child: TextButton(
                            onPressed: () async {
                              await SecureStorage().deleteAllData();
                              logOut(context);
                              Navigator.of(context).pop(true);
                            },
                            child: Text(
                              "Yes",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Container(
                            color: Colors.white,
                            width: 1,
                            height: 42,
                          ),
                        ),
                        Positioned(
                          right: 50,
                          child: TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(false);
                            },
                            child: Text(
                              "NO",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

  }



  void logOut(BuildContext context) async {
    final deviceToken = await SecureStorage().readSecureData("deviceToken");
    print("Device Token===> $deviceToken");
    await SecureStorage().deleteAllData();

    if (deviceToken != null && deviceToken.isNotEmpty) {
      await SecureStorage().writeSecureData("deviceToken", deviceToken);
    }


    if (isExitDialog) {

      SystemNavigator.pop();
    } else {

      Get.offAllNamed(Routes.login);
    }
  }


}