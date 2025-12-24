import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/screens/admin_access/attendance_list_for_approver/attendance_list_for_approver_controller.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/app_extensions.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:score_hcm/widgets/common_textfield.dart';

class AttendanceListForApproverScreen extends StatelessWidget {
  AttendanceListForApproverScreen({super.key});

  final SecureStorage _secureStorage = SecureStorage();

  final AttendanceListForApproverController controller =
      Get.put(AttendanceListForApproverController());

  @override
  Widget build(BuildContext context) {
    final list = controller.attendanceRequestList;
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text(
          "Attendance List For Approver",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.Purple,
      ),
      bottomSheet: Obx(
        () {
          return list.isEmpty
              ? const SizedBox.shrink()
              : BottomAppBar(
                  color: Colors.transparent,
                  height: 55,
                  padding: const EdgeInsets.all(5),
                  child: _buildActionButtonWidget(),
                );
        },
      ),
      body: SafeArea(
        child: Obx(() {
          if (list.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text("No attendance requests"),
              ),
            );
          }
          return CustomScrollView(
            slivers: [
              /// Header Row
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyHeaderDelegate(
                  child: Container(
                    color: const Color(0xFFEDE7F6),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        const SizedBox(
                          width: 5,
                        ),
                        SizedBox(
                          width: 45,
                          child: Center(
                            child: Obx(
                              () => Checkbox(
                                value: controller.areAllSelected,
                                onChanged: (_) => controller.toggleSelectAll(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 25,
                          width: 3,
                          child:
                          VerticalDivider(color: AppColors.grey, width: 1),
                        ),
                        const Expanded(
                            flex: 3,
                            child: Center(
                                child: Text("Date",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)))),
                        const SizedBox(
                          height: 25,
                          width: 3,
                          child:
                              VerticalDivider(color: AppColors.grey, width: 1),
                        ),
                        const Expanded(
                            flex: 5,
                            child: Center(
                                child: Text("Employee Name",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)))),
                        const SizedBox(
                          height: 25,
                          width: 3,
                          child:
                              VerticalDivider(color: AppColors.grey, width: 1),
                        ),
                        const Expanded(
                            flex: 4,
                            child: Center(
                                child: Text("Employee No",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)))),
                        const SizedBox(
                          height: 25,
                          width: 5,
                          child:
                              VerticalDivider(color: AppColors.grey, width: 1),
                        ),
                        const Expanded(
                            flex: 2,
                            child: Center(
                                child: Text("View",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)))),
                      ],
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  childCount: list.length,
                  (context, index) {
                    final reqId = list[index].id ?? 0;
                    final reason = list[index].reason ?? "";
                    final inTime = list[index].inTime ?? "";
                    final description = list[index].description ?? "";
                    final outTime = list[index].outTime ?? "";
                    final emp = list[index].employee;
                    final employeeName =
                        "${emp?.firstName ?? ''} ${emp?.lastName ?? ''}";
                    final employeeId = emp?.id ?? 0;
                    final employeeNo = emp?.employeeNo ?? "";
                    final date = list[index].date ?? 0;

                    return Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            controller.toggleSelection(reqId);
                          },
                          child: Obx(
                            () => Container(
                              color: controller.isSelected(reqId)
                                  ? Colors.purple.shade100
                                  : Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                children: [
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  SizedBox(
                                    width: 45,
                                    child: Checkbox(
                                      value: controller.isSelected(reqId),
                                      onChanged: (_) =>
                                          controller.toggleSelection(reqId),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 25,
                                    width: 3,
                                    child: VerticalDivider(
                                        color: AppColors.grey, width: 1),
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: Text(
                                      controller.formatDate(date.toString()),
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 10),
                                      )),
                                  const SizedBox(
                                    height: 25,
                                    width: 3,
                                    child: VerticalDivider(
                                        color: AppColors.grey, width: 1),
                                  ),
                                  Expanded(
                                      flex: 5,
                                      child: Text(
                                        employeeName,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 10),
                                      )),
                                  const SizedBox(
                                    height: 25,
                                    width: 3,
                                    child: VerticalDivider(
                                        color: AppColors.grey, width: 1),
                                  ),
                                  Expanded(
                                      flex: 4,
                                      child: Text(
                                        employeeNo,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 10),
                                      )),
                                  const SizedBox(
                                    height: 25,
                                    width: 5,
                                    child: VerticalDivider(
                                        color: AppColors.grey, width: 1),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: TextButton(
                                      onPressed: () async {
                                        Get.toNamed(Routes.approveAttendance,arguments: {
                                          "requestId":reqId.toString(),
                                          "reason":reason,
                                          "inTime":inTime,
                                          "description":description,
                                          "outTime":outTime,
                                          "employeeName":employeeName,
                                          "employeeNo":employeeNo,
                                          "employeeId":employeeId.toString(),
                                          "date":date.toString(),
                                          "outFencingEmpId":employeeId.toString(),
                                          "outFencingDate":date.toString(),
                                        });
                                      },
                                      child: const Text(
                                        "View",
                                        style: TextStyle(fontSize: 10),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Divider(
                          height: 1,
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildActionButtonWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: _buildButton(
              "Reject Selected",
              Colors.red.shade400,
              () {
                if (controller.selectedRequestIds.isEmpty) {
                  SnackbarHelper.showSnackbar(
                    title: "No Selection",
                    message: "Please select at least one request to reject.",
                  );
                  return;
                } else {
                  _buildReasonDialogue();
                }
              },
            ),
          ),
          15.kw,
          Expanded(
            child: _buildButton(
              "Approve Selected",
              AppColors.Purple,
                  () {
                if (controller.selectedRequestIds.isEmpty) {
                  SnackbarHelper.showSnackbar(
                    title: "No Selection",
                    message: "Please select at least one request to approve.",
                  );
                  return;
                } else {
                  _buildApproveDialogue();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String label, Color color, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
          fixedSize: const Size(170, 25),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          backgroundColor: color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))),
      child: Text(label,
          style: AppFonts.Inter.copyWith(
              fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
    );
  }

  Future<dynamic> _buildApproveDialogue() {
    return Get.dialog(
      AlertDialog(
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding:
        const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
        contentPadding: const EdgeInsets.all(10),
        titlePadding: EdgeInsets.zero,
        title: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 15),
          width: double.infinity,
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              color: AppColors.Purple),
          child: const Text(
            "Confirm Approval",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ),
        content: Container(
          padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
          width: double.infinity,
          child: const Text(
            "Confirm to approve this request:",
            style: TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.approveMultipleAttendanceRequest();
              Get.back();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  color: AppColors.Purple),
              child: const Text(
                "CONFIRM",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Future<dynamic> _buildReasonDialogue() {
    return Get.dialog(
      AlertDialog(
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding:
            const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
        contentPadding: const EdgeInsets.all(10),
        titlePadding: EdgeInsets.zero,
        title: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 15),
          width: double.infinity,
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              color: AppColors.Purple),
          child: const Text(
            "Reject Reason",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ),
        content: Container(
          padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Reason:",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              CommonTextField(
                controller: controller.multipleReqRejectionReason,
                keyboardType: TextInputType.text,
                hint: "Please enter the reason before reject the request",
                hintStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.rejectMultipleAttendanceRequest();
              Get.back();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  color: AppColors.Purple),
              child: const Text(
                "SUBMIT",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _StickyHeaderDelegate({required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => 50;

  @override
  double get minExtent => 50;

  @override
  bool shouldRebuild(_StickyHeaderDelegate oldDelegate) {
    return false;
  }
}
