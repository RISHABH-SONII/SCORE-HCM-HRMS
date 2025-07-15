import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/view_leave_status_list/view_leave_status_list_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/appfonts.dart';

class ViewLeaveStatusScreen extends StatelessWidget {
  ViewLeaveStatusScreen({super.key});

  ViewLeaveStatusListController controller = Get.put(ViewLeaveStatusListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        centerTitle: true,
        title: Text("Leave Request List",
            style: AppFonts.Inter.copyWith(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: AppColors.Purple,
      ),
      body: const Center(
        child: Text("Leave Status List"),
      )
      // SafeArea(child: Obx(() {
      //   if(list.isEmpty)
      // },))
    );
  }
}
