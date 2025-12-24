import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/view_leave_status_list/view_leave_status_list_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/appfonts.dart';

class ViewLeaveStatusScreen extends StatelessWidget {
  ViewLeaveStatusScreen({super.key});

  ViewLeaveStatusListController controller =
      Get.put(ViewLeaveStatusListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text(
          "Leave Request Status",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.Purple,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Obx(
          () {
            if (controller.leaveStatusList.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 150),
                  child: Text(
                    "Leave Status not found",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              itemCount: controller.leaveStatusList.length,
              itemBuilder: (context, index) {
                var leaveItem = controller.leaveStatusList[index];
                var status = leaveItem.status?.toString() ?? "Unknown";

                Color badgeColor;
                if (status == "LEAVE_APPROVED") {
                  badgeColor = Colors.green;
                } else if (status == "LEAVE_REJECTED") {
                  badgeColor = Colors.red;
                } else {
                  badgeColor = Colors.orange; // For Pending or others
                }

                return Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black54,
                                blurRadius: 3.5,
                                offset: Offset(1.5, 1))
                          ]),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 16.0,
                                right: 16.0,
                                top: 32.0,
                                bottom: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Leave Type: ${leaveItem.leaveType ?? '-'}",
                                  style: AppFonts.Inter.copyWith(fontSize: 14),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "From: ${controller.formatDate(leaveItem.leaveFromDate.toString())}",
                                  style: AppFonts.Inter.copyWith(
                                      color: Colors.grey[700], fontSize: 12),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "To: ${controller.formatDate(leaveItem.leaveToDate.toString())}",
                                  style: AppFonts.Inter.copyWith(
                                      color: Colors.grey[700], fontSize: 12),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Approve Reason: ${leaveItem.leaveApproveReason?.isNotEmpty == true ? leaveItem.leaveApproveReason : 'N/A'}",
                                  style: AppFonts.Inter.copyWith(
                                      color: Colors.grey[700], fontSize: 12),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Reject Reason: ${leaveItem.leaveRejectReason?.isNotEmpty == true ? leaveItem.leaveRejectReason : 'N/A'}",
                                  style: AppFonts.Inter.copyWith(
                                      color: Colors.grey[700], fontSize: 12),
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
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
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
                                    bottomRight: Radius.circular(10),
                                  )),
                              child: Text(
                                  "Applied Date: ${controller.formatDate(leaveItem.leaveAppliedDate.toString())}",
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold)),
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
        ),
      ),
    );
  }
}
