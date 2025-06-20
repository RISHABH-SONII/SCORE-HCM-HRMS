import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/apply_leave_screen/apply_leave_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/app_extensions.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'package:score_hcm/widgets/common_textfield.dart';

class ApplyLeaveScreen extends StatelessWidget {
  ApplyLeaveScreen({super.key});
  final ApplyLeaveController controller = Get.put(ApplyLeaveController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        backgroundColor: AppColors.Purple,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text("Apply Leave", style: AppFonts.Inter.copyWith(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // From Date
            Text("From Date :", style: AppFonts.Inter.copyWith()),
            CommonTextField(
              hint: "Select From Date",
              hintStyle: const TextStyle(color: Colors.black38),
              controller: controller.fromDateController,
              readOnly: true,
              onTap: () async {
                await controller.selectDate(context, controller.fromDateController);
                if (controller.fromDateController.text.isNotEmpty) {
                  controller.showFromDateError.value = false;
                  controller.resetWhenDateChanged();
                }
                controller.update();
              },
              suffixIcon: const Icon(Icons.calendar_today),
            ),
            // _buildDatePickWidget(context),
            Obx(() => controller.showFromDateError.value && controller.fromDateController.text.isEmpty
                ? const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('Please select From Date', style: TextStyle(color: Colors.red)),
            )
                : const SizedBox.shrink()),

            16.kh,

            // To Date
            Text("To Date :", style: AppFonts.Inter.copyWith()),
            CommonTextField(
              hint: "Select To Date",
              hintStyle: const TextStyle(color: Colors.black38),
              controller: controller.toDateController,
              readOnly: true,
              onTap: () async {
                await controller.selectDate(context, controller.toDateController);
                if (controller.toDateController.text.isNotEmpty) {
                  controller.showToDateError.value = false;
                  controller.resetAllSelections();
                }
                controller.update();
              },
              suffixIcon: const Icon(Icons.calendar_today),
            ),
            Obx(() => controller.showToDateError.value && controller.toDateController.text.isEmpty
                ? const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('Please select To Date', style: TextStyle(color: Colors.red)),
            )
                : const SizedBox.shrink()),
            16.kh,

            Text("Leave Duration :", style: AppFonts.Inter.copyWith()),
            8.kh,
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(controller.leaveDurationOptions.length,
                      (index) {
                    final option = controller.leaveDurationOptions[index];
                    return Obx(() => Row(
                      children: [
                        Radio<String>(
                          value: option,
                          groupValue: controller.selectedLeaveDuration.value,
                          onChanged: (value) {
                            if (value != null) {
                              controller.setLeaveDuration(value);
                              controller.selectedLeaveType.value = '';
                              controller.selectedleaveTypeId.value = 0;
                              controller.selectedReason.value = '';
                              controller.selectedReasonId.value = 0;
                              controller.errorMessage.value = '';
                              if (controller.showLeaveDurationError.value == true) {
                                controller.showLeaveDurationError.value = false;
                              }
                              controller.update();
                            }
                          },
                          materialTapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                          visualDensity:
                          VisualDensity.compact,
                        ),
                        Text(option, style: const TextStyle(fontSize: 14)),
                        35.kw,
                      ],
                    ));
                  }),
            ),
            Obx(() => controller.showLeaveDurationError.value
                ? const Padding(
              padding: EdgeInsets.only(top: 5),
              child: Text('Please select leave duration',
                  style: TextStyle(color: Colors.red)),
            )
                : const SizedBox.shrink()),

            16.kh,

            const Text('Leave Type:'),
            8.kh,
            Stack(
              children: [
                GetBuilder<ApplyLeaveController>(
                  builder: (controller) {
                    return DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        fillColor: Colors.white,
                        filled: true,
                      ),
                      value: controller.selectedLeaveType.value.isEmpty
                          ? null
                          : controller.selectedLeaveType.value,
                      hint: const Text('Select Leave Type'),
                      items: controller.leaveTypes.map((leave) {
                        return DropdownMenuItem<String>(
                          value: leave.leaveType,
                          child: Text(leave.leaveType ?? ''),
                        );
                      }).toList(),
                      onChanged: (value) {
                        // if (controller.isApiDataFetched.value) {
                        //   controller.selectedLeaveType.value = "";
                        //   controller.selectedLeaveTypeIndex.value = 0;
                        //   controller.selectedleaveTypeId.value = 0;
                        //   controller.selectedReason.value = '';
                        //   controller.selectedReasonId.value = 0;
                        //   controller.isApiDataFetched.value = false;
                        //   controller.update();
                        //   return;
                        // }

                        // Check all required fields are filled
                        final allFieldsValid =
                            controller.fromDateController.text.isNotEmpty &&
                                controller.toDateController.text.isNotEmpty &&
                                controller.selectedLeaveDuration.value.isNotEmpty;

                        if (allFieldsValid) {
                          controller.showFromDateError.value = false;
                          controller.showToDateError.value = false;
                          controller.showLeaveDurationError.value = false;

                          if (value != null) {
                            final selectedIndex = controller.leaveTypes
                                .indexWhere(
                                    (leave) => leave.leaveType == value);
                            final selected =
                            controller.leaveTypes[selectedIndex];

                            controller.selectedLeaveType.value =
                                selected.leaveType ?? '';
                            controller.selectedLeaveTypeIndex.value =
                                selectedIndex;
                            controller.selectedleaveTypeId.value =
                                selected.leaveId ?? 0;

                            if (controller.showLeaveTypeError.value) {
                              controller.showLeaveTypeError.value = false;
                            }

                            final reasonList = selected.leaveReasonList ?? [];
                            if (reasonList.isNotEmpty) {
                              controller.selectedReason.value =
                                  reasonList.first.reasonForLeave ?? '';
                              controller.selectedReasonId.value =
                                  reasonList.first.id ?? 0;
                            } else {
                              controller.selectedReason.value = '';
                              controller.selectedReasonId.value = 0;
                            }
                            controller.getInfoApi();
                            controller.update();
                          } else {
                            controller.selectedLeaveType.value = "";
                            controller.selectedLeaveTypeIndex.value = 0;
                            controller.selectedleaveTypeId.value = 0;
                            controller.selectedReason.value = '';
                            controller.selectedReasonId.value = 0;
                            controller.update();
                          }
                        }
                      },
                    );
                  },
                ),
                Obx(() => controller.showLeaveTypeError.value
                    ? const Padding(
                  padding: EdgeInsets.only(top: 65),
                  child: Text('Please select leave type',
                      style: TextStyle(color: Colors.red)),
                )
                    : const SizedBox.shrink()),
                GetBuilder<ApplyLeaveController>(
                  builder: (controller) {
                    final allFieldsValid =
                        controller.fromDateController.text.isNotEmpty &&
                            controller.toDateController.text.isNotEmpty &&
                            controller.selectedLeaveDuration.value.isNotEmpty;

                    return allFieldsValid
                        ? const SizedBox.shrink()
                        : Positioned.fill(
                      child: GestureDetector(
                        onTap: () {
                          if (controller.fromDateController.text.isEmpty) {
                            controller.showFromDateError.value = true;
                          }
                          if (controller.toDateController.text.isEmpty) {
                            controller.showToDateError.value = true;
                          }
                          if (controller.selectedLeaveDuration.value.isEmpty) {
                            controller.showLeaveDurationError.value = true;
                          }
                          controller.update();
                        },
                        child: Container(color: Colors.transparent),
                      ),
                    );
                  },
                ),
              ],
            ),

            16.kh,

            const Text('Reason:'),
            8.kh,
            Stack(
              children: [
                GetBuilder<ApplyLeaveController>(
                  builder: (controller) {
                    final selectedLeaveType = controller.selectedLeaveType.value;
                    final isLeaveTypeSelected = selectedLeaveType.isNotEmpty;
                    final reasons = isLeaveTypeSelected
                        ? controller.leaveTypes[controller.selectedLeaveTypeIndex.value].leaveReasonList ?? []
                        : [];

                    return DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        fillColor: Colors.white,
                        filled: true,
                      ),
                      value: controller.selectedReason.value.isEmpty ? null : controller.selectedReason.value,
                      hint: const Text('Select Reason'),
                      items: reasons.map((reason) {
                        return DropdownMenuItem<String>(
                          value: reason.reasonForLeave,
                          child: Text(reason.reasonForLeave ?? ''),
                        );
                      }).toList(),
                      onChanged: isLeaveTypeSelected
                          ? (value) {
                        if(controller.showLeaveTypeError.value == true){
                          controller.showLeaveTypeError.value = false;
                          controller.update();
                        }
                        if (value != null) {
                          final selected = reasons.firstWhere(
                                (r) => r.reasonForLeave == value,
                            orElse: () => reasons.first,
                          );
                          controller.selectedReason.value = selected.reasonForLeave ?? '';
                          controller.selectedReasonId.value = selected.id ?? 0;
                          controller.update();
                        }
                      }
                          : null, // disable dropdown if no leave type selected
                    );
                  },
                ),
                // Overlay that disables interaction and shows error if Leave Type is not selected
                GetBuilder<ApplyLeaveController>(
                  builder: (controller) {
                    final isLeaveTypeSelected = controller.selectedLeaveType.value.isNotEmpty;
                    return isLeaveTypeSelected
                        ? const SizedBox.shrink()
                        : Positioned.fill(
                      child: GestureDetector(
                        onTap: () {
                          // Show an error message or update a flag to show error text
                          controller.showLeaveTypeError.value = true;
                          controller.update();
                        },
                        child: Container(color: Colors.transparent),
                      ),
                    );
                  },
                ),
              ],
            ),

            GetBuilder<ApplyLeaveController>(
              builder: (controller) {
                if (controller.selectedLeaveType.value == "Compensatory Off") {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     16.kh,
                      Text("Comp OFF :", style: AppFonts.Inter.copyWith()),
                      CommonTextField(
                        controller: controller.compOffController,
                        readOnly: true,
                        onTap: () => controller.selectDate(context, controller.compOffController),
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                    ],
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),

            16.kh,
            _buildNormalTextFields("Submit To :", controller.submitToController),
            16.kh,
            _buildNormalTextFields("Description :", controller.descriptionController),
            16.kh,
            _buildNormalTextFields("Contact Person :", controller.contactPersonController),
            16.kh,
            _buildNormalTextFields("Contact Number :", controller.contactNumberController,keyBoardType: TextInputType.phone),
            16.kh,
            _buildNormalTextFields("Contact Address :", controller.contactAddressController),
            16.kh,

            Obx(() => controller.errorMessage.value.isNotEmpty
                ? Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Text(controller.errorMessage.value, style: const TextStyle(color: Colors.red)),
            )
                : const SizedBox.shrink()),

            _buildActionButtonWidget(),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     ElevatedButton(
            //       onPressed: () {
            //         controller.validateAndSubmitLeaveRequest();
            //       },
            //       style: ElevatedButton.styleFrom(backgroundColor: AppColors.Purple),
            //       child: Text("Submit", style: AppFonts.Inter.copyWith(color: Colors.white)),
            //     ),
            //     20.kw,
            //     ElevatedButton(
            //       onPressed: () {
            //         controller.resetAllSelections();
            //       },
            //       style: ElevatedButton.styleFrom(backgroundColor: AppColors.Purple),
            //       child: Text("Reset", style: AppFonts.Inter.copyWith(color: Colors.white)),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildNormalTextFields(String labelName,TextEditingController controller,{TextInputType? keyBoardType}){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelName, style: AppFonts.Inter.copyWith()),
        5.kh,
        CommonTextField(controller: controller,keyboardType: keyBoardType ?? TextInputType.text)
      ],
    );
  }

  Widget _buildActionButtonWidget(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () {
            controller.validateAndSubmitLeaveRequest();
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.Purple),
          child: Text("Submit", style: AppFonts.Inter.copyWith(color: Colors.white)),
        ),
        20.kw,
        ElevatedButton(
          onPressed: () {
            controller.resetAllSelections();
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.Purple),
          child: Text("Reset", style: AppFonts.Inter.copyWith(color: Colors.white)),
        ),
      ],
    );
  }

  // Widget _buildDatePickWidget(BuildContext context, String labelName, String hintText, ){
  //   return Column(
  //     children: [
  //       Text("From Date :", style: AppFonts.Inter.copyWith()),
  //       CommonTextField(
  //         hint: "Select From Date",
  //         hintStyle: const TextStyle(color: Colors.black38),
  //         controller: controller.fromDateController,
  //         readOnly: true,
  //         onTap: () async {
  //           await controller.selectDate(context, controller.fromDateController);
  //           if (controller.fromDateController.text.isNotEmpty) {
  //             controller.showFromDateError.value = false;
  //             controller.resetAllSelections();
  //           }
  //           controller.update();
  //         },
  //         suffixIcon: const Icon(Icons.calendar_today),
  //       ),
  //     ],
  //   );
  // }
}
