import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/attendance_relgularization/controller/attendance_regularization_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/app_extensions.dart';
import 'package:score_hcm/widgets/common_textfield.dart';

import '../../../utils/appfonts.dart';

class AttendanceRegularizationScreen extends StatelessWidget {
  AttendanceRegularizationScreen({super.key});

  final AttendanceRegularizationController controller =
      Get.put(AttendanceRegularizationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        centerTitle: true,
        title: Text("Attendance Regularization",
            style: AppFonts.Inter.copyWith(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: AppColors.Purple,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDatePickerFields(context),
              16.kh,
              _buildTimePickerFields(context),
              16.kh,
              _buildImpFieldLabel("Reason"),
              5.kh,
              _buildReasonSelectDropDown(),
              16.kh,
              _buildImpFieldLabel("Submit To"),
              5.kh,
              CommonTextField(controller: controller.submitToController),
              16.kh,
              Text("Description :", style: AppFonts.Inter.copyWith()),
              5.kh,
              CommonTextField(
                controller: controller.descriptionController,
                maxLines: 5,
              ),
              16.kh,
              _buildErrorMessage(),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReasonSelectDropDown(){
    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        fillColor: Colors.white,
        filled: true,
      ),
      hint: const Text("Select Reason"),
      value: controller.selectedReason.value.isEmpty
          ? null
          : controller.selectedReason.value,
      items: controller.reasonList.map((reason) {
        return DropdownMenuItem<String>(
          value: reason,
          child: Text(reason),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          controller.selectedReason.value = value;
          controller.errorMessage.value = "";
        }
      },
    );
  }
  Widget _buildDatePickerFields(BuildContext context){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImpFieldLabel("From Date"),
                // Text("From Date :", style: AppFonts.Inter.copyWith()),
                5.kh,
                CommonTextField(
                  controller: controller.fromDateController,
                  readOnly: true,
                  onTap: () async {
                    final selectedDate =
                    await controller.selectDate(context);
                    if (selectedDate.isNotEmpty) {
                      controller.fromDateController.text = selectedDate;
                      controller.resetWhenDateChanged();
                    }
                  },
                  suffixIcon: const Icon(Icons.calendar_today),
                ),
              ],
            )),
        10.kw,
        Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImpFieldLabel("To Date"),
                5.kh,
                CommonTextField(
                  controller: controller.toDateController,
                  readOnly: true,
                  onTap: () async {
                    final selectedDate =
                    await controller.selectDate(context);
                    if (selectedDate.isNotEmpty) {
                      controller.toDateController.text = selectedDate;
                      controller.resetWhenDateChanged();
                    }
                  },
                  suffixIcon: const Icon(Icons.calendar_today),
                ),
              ],
            )),
      ],
    );
  }

  Widget _buildTimePickerFields(BuildContext context){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImpFieldLabel("In-Time"),
              const SizedBox(
                height: 5,
              ),
              CommonTextField(
                controller: controller.inTimeController,
                readOnly: true,
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (picked != null) {
                    controller.inTimeController.text =
                        picked.format(context);
                    controller.errorMessage.value = "";
                  }
                },
                suffixIcon: const Icon(Icons.access_time),
              ),
            ],
          ),
        ),
        10.kw,
        Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImpFieldLabel("Out-Time"),
                5.kh,
                CommonTextField(
                  controller: controller.outTimeController,
                  readOnly: true,
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (picked != null) {
                      controller.outTimeController.text =
                          picked.format(context);
                      controller.errorMessage.value = "";
                    }
                  },
                  suffixIcon: const Icon(Icons.access_time),
                ),
              ],
            )),
      ],
    );
  }

  Widget _buildImpFieldLabel(String labelName) {
    return RichText(
      text: TextSpan(children: [
        TextSpan(text: labelName, style: AppFonts.Inter.copyWith()),
        TextSpan(text: "*", style: AppFonts.Inter.copyWith(color: Colors.red)),
      ]),
    );
  }

  Widget _buildErrorMessage() {
    return Obx(() => controller.errorMessage.value.isNotEmpty
        ? Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Text(controller.errorMessage.value,
                style: const TextStyle(color: Colors.red)),
          )
        : const SizedBox.shrink());
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () {
            controller.validateAndSubmitLeaveRequest();
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.Purple),
          child: Text("Submit",
              style: AppFonts.Inter.copyWith(color: Colors.white)),
        ),
        const SizedBox(width: 20),
        ElevatedButton(
          onPressed: () {
            controller.resetAllSelections();
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.Purple),
          child: Text("Reset",
              style: AppFonts.Inter.copyWith(color: Colors.white)),
        ),
      ],
    );
  }
}
