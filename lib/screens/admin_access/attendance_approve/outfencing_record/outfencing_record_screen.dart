import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/screens/admin_access/attendance_approve/outfencing_record/outfencing_record_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/appfonts.dart';

class OutFencingRecordScreen extends StatelessWidget {
  OutFencingRecordScreen({super.key});

  final OutFencingRecordController controller =
      Get.put(OutFencingRecordController());

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.Purple,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.grey.shade300,
        appBar: AppBar(
          backgroundColor: AppColors.Purple,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text("Approve Attendance",
              style:
                  AppFonts.Inter.copyWith(fontSize: 18, color: Colors.white)),
        ),
        body: Obx(
          () {
            if (controller.attendanceOutFencingList.isEmpty &&
                controller.inLocation.value.isEmpty &&
                controller.outLocation.value.isEmpty) {
              return const Center(child: Text("No records found"));
            }

            return ListView.builder(
              shrinkWrap: true,
              itemCount: controller.attendanceOutFencingList.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final record = controller.attendanceOutFencingList[index];
                // Convert timestamp to readable date
                final dateTime =
                    DateTime.fromMillisecondsSinceEpoch(record.date ?? 0);
                final formattedDate =
                    DateFormat('dd MMM yyyy').format(dateTime);

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 4.0),
                        decoration: const BoxDecoration(
                          color: AppColors.Purple,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(5),
                              topRight: Radius.circular(5)),
                        ),
                        child: Text("Date: $formattedDate",
                            style: const TextStyle(
                                fontSize: 16, color: AppColors.grey)),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(5),
                                bottomRight: Radius.circular(5)),
                            border: Border(
                                right: BorderSide(
                                    color: AppColors.lightPurple, width: 1),
                                bottom: BorderSide(
                                    color: AppColors.lightPurple, width: 1),
                                left: BorderSide(
                                    color: AppColors.lightPurple, width: 1)),
                            boxShadow: [
                              BoxShadow(color: AppColors.grey, blurRadius: 10)
                            ]),
                        padding: const EdgeInsets.only(
                            right: 8.0, left: 8.0, bottom: 4.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 8),
                            Text("In Time: ${record.inTime ?? '-'}"),
                            Text(
                                "In Location: ${controller.inLocation.isNotEmpty ? controller.inLocation.value : 'N/A'}"),
                            const Divider(),
                            Text(
                                "Out Time: ${record.outTime ?? 'Not Recorded'}"),
                            Text(
                                "Out Location: ${controller.outLocation.isNotEmpty ? controller.outLocation.value : 'Not Recorded'}"),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
