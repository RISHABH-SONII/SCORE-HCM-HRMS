import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/view_attendance_history_list/view_attendance_history_list_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'package:score_hcm/widgets/common_textfield.dart';

class ViewAttendanceHistoryListScreen extends StatelessWidget {
  ViewAttendanceHistoryListScreen({super.key});

  ViewAttendanceHistoryListController controller =
      Get.put(ViewAttendanceHistoryListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text(
          "Attendance History",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.Purple,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CommonTextField(
                      suffixConstraints:
                          const BoxConstraints(minWidth: 36, minHeight: 46),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 10.0),
                      hint: "From Date",
                      hintStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                      controller: controller.fromDateController,
                      readOnly: true,
                      onTap: () async {
                        await controller.selectDate(
                            context, controller.fromDateController);
                      },
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    flex: 2,
                    child: CommonTextField(
                      suffixConstraints:
                          const BoxConstraints(minWidth: 36, minHeight: 46),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 10.0),
                      hint: "To Date",
                      hintStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                      controller: controller.toDateController,
                      readOnly: true,
                      onTap: () async {
                        await controller.selectDate(
                            context, controller.toDateController);
                      },
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.Purple,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 2.0, vertical: 12.0)),
                        onPressed: () {
                          controller.fetchAttendanceHistoryList();
                        },
                        child: const Text("Search")),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Obx(
                () {
                  return controller.attendanceHistoryList.isEmpty
                      ? const Column(
                        children: [
                          SizedBox(height: 280),
                          Center(
                              child: Text("Attendance history not found"),
                            ),
                        ],
                      )
                      : ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: controller.attendanceHistoryList.length,
                          itemBuilder: (context, index) {
                            var attendanceHistory =
                                controller.attendanceHistoryList[index];
                            var status = attendanceHistory.status?.toString() ??
                                'Unknown';
                            Color badgeColor;
                            if (status == "APPROVED") {
                              badgeColor = Colors.green;
                            } else if (status == "REJECTED") {
                              badgeColor = Colors.red;
                            } else {
                              badgeColor =
                                  Colors.orange; // For Pending or others
                            }
                            return Column(
                              children: [
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 16.0,
                                            right: 16.0,
                                            top: 32.0,
                                            bottom: 16.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Name: ${attendanceHistory.name ?? 'N/A'}",
                                              style: AppFonts.Inter.copyWith(
                                                  fontSize: 14),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              "Employee No: ${attendanceHistory.employeeNo ?? 'N/A'}",
                                              style: AppFonts.Inter.copyWith(
                                                  color: Colors.grey[700]),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              "Attendance Mode: ${attendanceHistory.attendanceMode ?? 'N/A'}",
                                              style: AppFonts.Inter.copyWith(
                                                  color: Colors.grey[700]),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              "In-Time: ${attendanceHistory.inTime ?? 'N/A'}",
                                              style: AppFonts.Inter.copyWith(
                                                  color: Colors.grey[800]),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              "Out-Time: ${attendanceHistory.outTime ?? 'N/A'}",
                                              style: AppFonts.Inter.copyWith(
                                                  color: Colors.grey[800]),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4, horizontal: 8),
                                          decoration: BoxDecoration(
                                              color: badgeColor,
                                              borderRadius:
                                                  const BorderRadius.only(
                                                topLeft: Radius.circular(10),
                                                bottomRight:
                                                    Radius.circular(10),
                                              )),
                                          child: Text(status,
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold)),
                                        ),
                                      ),
                                      Positioned(
                                        top: 0,
                                        left: 0,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4, horizontal: 8),
                                          decoration: const BoxDecoration(
                                              color: AppColors.Purple,
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(10),
                                                bottomRight:
                                                    Radius.circular(10),
                                              )),
                                          child: Text(
                                            "Date: ${controller.formatDate(attendanceHistory.date.toString())}",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                )
                              ],
                            );
                          },
                        );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
