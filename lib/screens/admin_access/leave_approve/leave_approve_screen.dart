import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/admin_access/leave_approve/leave_approve_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/app_extensions.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'package:score_hcm/widgets/common_textfield.dart';

class LeaveApproveScreen extends StatelessWidget {
  LeaveApproveScreen({super.key});

  final LeaveApproveController controller = Get.put(LeaveApproveController());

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
          title: Text("Approve Leave",
              style:
                  AppFonts.Inter.copyWith(fontSize: 18, color: Colors.white)),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Employee Name :", style: AppFonts.Inter.copyWith()),
              5.kh,
              CommonTextField(
                controller: controller.employeeNameController,
                readOnly: true,
              ),
              16.kh,
              Text("Employee No :", style: AppFonts.Inter.copyWith()),
              5.kh,
              CommonTextField(
                controller: controller.employeeNoController,
                readOnly: true,
              ),
              16.kh,
              Text("Leave Type :", style: AppFonts.Inter.copyWith()),
              5.kh,
              CommonTextField(
                controller: controller.leaveTypeController,
                readOnly: true,
              ),
              16.kh,
              Text("Leave Applied Date :", style: AppFonts.Inter.copyWith()),
              5.kh,
              CommonTextField(
                controller: controller.appliedDateController,
                readOnly: true,
              ),
              16.kh,
              Obx(() {
                return controller.isCompOffLeave.value
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('CompOff Leave :'),
                          5.kh,
                          CommonTextField(
                            controller: controller.compOffDateController,
                            readOnly: true,
                          ),
                          16.kh,
                        ],
                      )
                    : const SizedBox.shrink();
              }),
              // From Date
              Text("Leave From :", style: AppFonts.Inter.copyWith()),
              5.kh,
              CommonTextField(
                controller: controller.fromDateController,
                readOnly: true,
              ),
              16.kh,
              // To Date
              Text("Leave To :", style: AppFonts.Inter.copyWith()),
              5.kh,
              CommonTextField(
                controller: controller.toDateController,
                readOnly: true,
              ),
              16.kh,
              const Text('Leave Reason:'),
              5.kh,
              CommonTextField(
                controller: controller.reasonController,
                readOnly: true,
              ),
              16.kh,
              _buildNormalTextFields(
                  "Leave Description :", controller.descriptionController,
                  maxLines: 6),

              25.kh,
              _buildActionButtonWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNormalTextFields(
      String labelName, TextEditingController controller,
      {TextInputType? keyBoardType, int? maxLines}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelName, style: AppFonts.Inter.copyWith()),
        5.kh,
        CommonTextField(
            readOnly: true,
            maxLines: maxLines ?? 1,
            controller: controller,
            keyboardType: keyBoardType ?? TextInputType.text)
      ],
    );
  }

  Widget _buildActionButtonWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: _buildButton(
              "Reject",
              Colors.red.shade400,
              () {
                _buildRejectDialogue();
              },
            ),
          ),
          15.kw,
          Expanded(
            child: _buildButton(
              "Approve",
              AppColors.Purple,
              () {
                _buildApproveDialogue(isReason: true);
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
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          backgroundColor: color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))),
      child: Text(label,
          style: AppFonts.Inter.copyWith(
              fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
    );
  }

  Future<dynamic> _buildApproveDialogue({bool isReason = false}) {
    return Get.dialog(AlertDialog(
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding:
          const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
      contentPadding: const EdgeInsets.all(10),
      titlePadding: EdgeInsets.zero,
      title: Container(
        alignment: Alignment.center,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: const BoxDecoration(
          color: AppColors.Purple,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(20), topLeft: Radius.circular(20)),
        ),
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
        child: isReason
            ? Column(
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
                    controller: controller.approveReasonController,
                    keyboardType: TextInputType.text,
                    hint: "Please enter the reason before approve the request",
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                ],
              )
            : const Text(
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
            controller.approveLeaveRequest(
                controller.leaveRequestIdController.text.toString());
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
    ));
  }

  Future<dynamic> _buildRejectDialogue() {
    return Get.dialog(AlertDialog(
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding:
          const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
      contentPadding: const EdgeInsets.all(10),
      titlePadding: EdgeInsets.zero,
      title: Container(
        alignment: Alignment.center,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: const BoxDecoration(
          color: AppColors.Purple,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(20), topLeft: Radius.circular(20)),
        ),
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
              controller: controller.rejectReasonController,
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
            controller.rejectLeaveRequest(
                controller.leaveRequestIdController.text.toString());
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
    ));
  }
}
