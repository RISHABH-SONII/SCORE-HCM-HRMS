import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/screens/home_screen/controller/home_controller.dart';
import 'package:score_hcm/screens/home_screen/location_service/location_service.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'dart:convert';

import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;

class CustomDrawer extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());
  final SecureStorage _secureStorage = SecureStorage();
  final LocationService _locationService = LocationService();



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 60.0),
        child: Drawer(
          backgroundColor: Colors.deepPurple,
          child: Stack(
            children: [
              Column(
                children: [
                  // User Info Section
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 25.0, horizontal: 15),
                    child: Row(
                      children: [
                        /*CircleAvatar(
                          radius: 40,
                          backgroundImage: AssetImage(
                              'assets/images/profile.png'), // Replace with user image
                        ),
                        SizedBox(width: 16),*/
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            empProfileImage,
                            /*CircleAvatar(
                              radius: 40,
                              backgroundImage: AssetImage('assets/images/profile.png'), // Replace with user image
                            ),*/
                            Obx(
                              () => Text(
                                "${homeController.empName}",
                                style: AppFonts.Montserrat.copyWith(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Obx(
                              () => Text(
                                "${homeController.empMail}",
                                style: AppFonts.Montserrat.copyWith(
                                  fontSize: 10,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Drawer Items Section
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                        ),
                        padding: EdgeInsets.all(16.0),
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            Visibility(
                              visible: homeController.isAttendanceMode.value,
                              child: _buildDrawerItem(
                                  Icons.check_circle, 'Mark Attendance', () {
                                homeController.markAttendance();
                              }),
                            ),
                            _buildDrawerItem(
                                Icons.schedule, 'Attendance Regularization',
                                () {
                              Get.toNamed(Routes.attendanceRegularization);
                            }),
                            _buildDrawerItem(
                                Icons.access_time, 'Change In Time / Out Time',
                                () {
                              Get.toNamed(Routes.changeInTimeOutTime);
                            }),
                            _buildDrawerItem(
                                Icons.assignment, 'Apply For Leave', () {
                              Get.toNamed(Routes.applyLeave);
                            }),
                            _buildDrawerItem(
                                Icons.assignment, 'Approve attendance change time', () {
                              Get.toNamed(Routes.approveAttendanceChangeRequestList);
                            }),
                            _buildDrawerItem(
                                Icons.assignment, 'Approve attendance', () {
                              Get.toNamed(Routes.approveAttendanceList);
                            }),
                            _buildDrawerItem(Icons.assignment, 'Approve leave',
                                () {
                              Get.toNamed(Routes.approveLeaveList);
                            }),
                            _buildDrawerItem(Icons.assignment, 'Leave status',
                                () {
                              Get.toNamed(Routes.leaveStatus);
                            }),
                            _buildDrawerItem(Icons.assignment, 'Leave balance',
                                () {
                              Get.toNamed(Routes.leaveBalance);
                            }),
                            _buildDrawerItem(
                                Icons.assignment, 'Attendance history', () {
                              Get.toNamed(Routes.attendanceHistory);
                            }),
                            _buildDrawerItem(Icons.logout, 'LogOut', () async {
                              showDialogue();
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showDialogue() {
    Get.defaultDialog(
      title: "Confirm Logout",
      radius: 10,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          const Text(
            "Are you sure you want to log out?",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text("Cancel",
                      style: TextStyle(color: Colors.black)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    Get.back(); // close dialog
                    await homeController.logOut(); // perform logout
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.Purple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text("Log Out",
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Future<void> logoutApi() async {
  //
  //   try {
  //     final deviceData = await _locationService.getLatLongAndIMEI().timeout(const Duration(seconds: 10));
  //     final body = await _prepareRequestBody(
  //       isLocationEnabled: homeController.isLocationEnable.value,
  //       isFencingApplicable: homeController.isFencingApplicable.value,
  //       inFencing: homeController.inFencing.value,
  //       deviceData: deviceData,
  //     );
  //
  //     final cookie = await _secureStorage.readSecureData("cookie");
  //     if (cookie == null || cookie.isEmpty) {
  //       _handleError("Authentication cookie not found");
  //     }
  //     DialogHelper.showLoading();
  //
  //     final response = await http.post(
  //       Uri.parse(ApiUrls.logOut),
  //       headers: {
  //         "Cookie": cookie,
  //         "Content-Type": "application/json",
  //       },
  //       body: jsonEncode(body),
  //     ).timeout(const Duration(seconds: 5));
  //
  //     DialogHelper.dismissDialog();
  //
  //     if (response.statusCode != 200) {
  //       _handleError("Failed to logout: HTTP ${response.statusCode}");
  //       return;
  //     }
  //
  //     final json = jsonDecode(response.body);
  //     final message = json["message"] ?? "No message from server";
  //     final status = json["success"] == true;
  //
  //     if (status == true) {
  //       _secureStorage.deleteAllData();
  //       Get.offAllNamed(Routes.login);
  //       SnackbarHelper.showSnackbar(title: "Success", message: message);
  //     } else {
  //       SnackbarHelper.showSnackbar(title: "Failed", message: message);
  //     }
  //   } on TimeoutException {
  //     await _handleError("Request timed out");
  //   } on http.ClientException catch (e) {
  //     await _handleError("Network error: ${e.message}");
  //   } on FormatException {
  //     await _handleError("Invalid server response");
  //   } catch (e) {
  //     _handleError("Something went wrong : ${e.toString()}");
  //   }
  // }
  //
  // Future<Map<String, dynamic>> _prepareRequestBody({
  //   required bool isLocationEnabled,
  //   required bool isFencingApplicable,
  //   required bool inFencing,
  //   required Map<String, dynamic> deviceData,
  // }) async {
  //   final latitude = deviceData['latitude'];
  //   final longitude = deviceData['longitude'];
  //   final imei = deviceData['imei'] ?? 'unknown';
  //   final location = deviceData['location'] ?? 'LiveLocation';
  //
  //   final body = {
  //     'imei': imei,
  //     'location': location,
  //   };
  //
  //   if (isLocationEnabled) {
  //     // Validate coordinates
  //     if (latitude == null || longitude == null) {
  //       SnackbarHelper.showSnackbar(title: "Location status", message: "Invalid location coordinates");
  //     }
  //     body['Coordinates'] = "$latitude, $longitude";
  //     body["inFencing"] = isFencingApplicable ? inFencing : true;
  //   } else {
  //     body["Coordinates"] = "NoCoordinates";
  //     body["inFencing"] = true;
  //   }
  //   return body;
  // }

  // Future<void> _handleError(String error) async {
  //   if (Get.isDialogOpen == true) {
  //     DialogHelper.dismissDialog();
  //   }
  //   SnackbarHelper.showSnackbar(title: "Failed", message: error);
  // }

  Widget get empProfileImage => Obx(() {
        final imageString = homeController.empImage.value;

        if (imageString.isNotEmpty) {
          try {
            final Uint8List imageBytes = base64Decode(imageString);
            return CircleAvatar(
              radius: 45, // radius = half of your previous height (90)
              backgroundImage: MemoryImage(imageBytes),
              onBackgroundImageError: (_, __) {},
              backgroundColor: Colors.transparent,
            );
          } catch (e) {
            return _placeholderCircleImage(); // fallback if base64 is invalid
          }
        } else {
          return _placeholderCircleImage(); // fallback if image string is empty
        }
      });

  Widget _placeholderCircleImage() {
    return const CircleAvatar(
      radius: 45,
      backgroundImage: AssetImage("assets/images/profile.png"),
      backgroundColor: Colors.transparent,
    );
  }

  Widget _buildDrawerItem(
      IconData icon, String title, VoidCallback onTapAction) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTapAction,
          child: Row(children: [
            Icon(icon, color: AppColors.lightPurple),
            SizedBox(
              width: 10,
            ),
            Text(
              title,
              style: AppFonts.Montserrat.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87),
            ),
          ]),
        ),
        Divider(color: AppColors.grey, thickness: 1),

        // ListTile(
        //   leading: Icon(icon, color: Colors.deepPurple),
        //   title: Text(
        //     title,
        //     style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black87),
        //   ),
        //   onTap: onTapAction, // Callback for item tap
        // ),
        // Divider(color: Colors.grey.shade300, thickness: 1),
      ],
    );
  }
}
