import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/view_leave_balance_list/view_leave_balance_list_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/appfonts.dart';

class ViewLeaveBalanceListScreen extends StatelessWidget {
  ViewLeaveBalanceListScreen({super.key});

  ViewLeaveBalanceListController controller =
      Get.put(ViewLeaveBalanceListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text("Leave Balance",
          style: TextStyle(color: Colors.white, fontSize: 18),
            ),
        centerTitle: true,
        backgroundColor: AppColors.Purple,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 16.0),
        child: SingleChildScrollView(
          child: Obx(
            () {
              return controller.leaveBalanceList.isEmpty
                  ? const Column(
                    children: [
                      SizedBox(
                        height: 280,
                      ),
                      Center(
                          child: Text("Leave status not found"),
                        ),
                    ],
                  )
                  : ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.leaveBalanceList.length,
                      itemBuilder: (context, index) {
                        var leaveBalanceListItem = controller.leaveBalanceList[index];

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
                                    padding: const EdgeInsets.only(left: 16.0,right: 16.0,top: 32.0,bottom: 16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Max Leave Allowed Per Year: ${leaveBalanceListItem.maxLeaveAllowedPerYear ?? '-'}",
                                          style: AppFonts.Inter.copyWith(color: Colors.grey[700],fontSize: 12),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "Opening Balance: ${leaveBalanceListItem.openingBalance ?? '-'}",
                                          style: AppFonts.Inter.copyWith(color: Colors.grey[700],fontSize: 12),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "Leave Credited: ${leaveBalanceListItem.leaveCredited ?? '-'}",
                                          style: AppFonts.Inter.copyWith(color: Colors.grey[700],fontSize: 12),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "Leave Taken: ${leaveBalanceListItem.leaveTaken ?? '-'}",
                                          style: AppFonts.Inter.copyWith(color: Colors.grey[700],fontSize: 12),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "Leave Balance: ${leaveBalanceListItem.leaveBalance ?? '-'}",
                                          style: AppFonts.Inter.copyWith(fontSize: 14),
                                        ),
                                      ],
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
                                          )
                                      ),
                                      child: Text(
                                          "Leave Type: ${leaveBalanceListItem.leaveType ?? '-'}",
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold
                                          )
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
          ),
        ),
      ),
    );
  }
}
