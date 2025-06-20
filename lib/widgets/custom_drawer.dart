import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/routes/routes.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/appfonts.dart';

import '../screens/home_screen/controller/home_controller.dart';import 'dart:convert';

import 'exit_widget.dart';

class CustomDrawer extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());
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
                    padding: const EdgeInsets.symmetric(vertical: 25.0, horizontal: 15),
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
                              child: _buildDrawerItem(Icons.check_circle, 'Mark Attendance', () {
                                homeController.callMarkAttendanceAPI();
                              }),
                            ),
                            _buildDrawerItem(Icons.schedule, 'Attendance Regularization', () {
                             Get.toNamed(Routes.attendanceRegularization);
                            }),
                            _buildDrawerItem(Icons.access_time, 'Change In Time / Out Time', () {
                              Get.toNamed(Routes.changeInTimeOutTime);
                            }),
                            _buildDrawerItem(Icons.assignment, 'Apply For Leave', () {
                              Get.toNamed(Routes.applyLeave);
                            }),
                            _buildDrawerItem(Icons.monetization_on, 'Apply For Loan', () {
                              // Navigate to Apply For Loan page
                              Navigator.pushNamed(context, '/applyLoan');
                            }),
                            _buildDrawerItem(Icons.receipt, 'View Pay Slip', () {
                              // Navigate to View Pay Slip page
                              Navigator.pushNamed(context, '/viewPaySlip');
                            }),
                            _buildDrawerItem(Icons.help, 'New Query', () {
                              // Navigate to New Query page
                              Navigator.pushNamed(context, '/newQuery');
                            }),
                            _buildDrawerItem(Icons.lock, 'Change Password', () {
                              // Navigate to Change Password page
                              Navigator.pushNamed(context, '/changePassword');
                            }),
                            _buildDrawerItem(Icons.policy, 'Policy', () {
                              // Navigate to Policy page
                              Navigator.pushNamed(context, '/policy');
                            }),
                            _buildDrawerItem(Icons.calendar_today, 'View Holiday', () {
                              // Navigate to View Holiday page
                              Navigator.pushNamed(context, '/viewHoliday');
                            }),
                            _buildDrawerItem(Icons.logout, 'LogOut', () async {

                                bool? result = await showDialog<bool>(
                                  context: context,
                                  // Use the context from onTap directly
                                  builder: (context) {
                                    return ExitDialogScreen(
                                      isExitDialog: false, // Set this to false to indicate it's a logout dialog
                                    );
                                  },
                                );

                             // Navigator.pushNamed(context, '/viewHoliday');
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


  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTapAction) {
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
              style: AppFonts.Montserrat.copyWith(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black87),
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
