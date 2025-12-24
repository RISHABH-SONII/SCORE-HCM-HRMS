import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:score_hcm/screens/change_inTime_outTime/controller/change_inTime_outTime_controller.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/app_extensions.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'package:score_hcm/widgets/common_textfield.dart';


class ChangeInTimeOutTimeScreen extends StatelessWidget {
  ChangeInTimeOutTimeScreen({super.key});

  final ChangeInTimeOutTimeController controller =
  Get.put(ChangeInTimeOutTimeController());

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
          centerTitle: true,
          title: Text("Change In Time / Out Time",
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
                _submitToDropDownBuilder(),
                // CommonTextField(controller: controller.submitToController),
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
      ),
    );
  }
  Widget _submitToDropDownBuilder() {
    return Obx(() {
      return DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          isExpanded: true,
          alignment: Alignment.center,
          hint: const Row(
            children: [
              Expanded(
                child: Text(
                  'Select Leave Approver',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          value: controller.submitTO.value,
          items: controller.approverListData.map((approver) {
            return DropdownMenuItem<String>(
              value: "${approver.firstName} ${approver.lastName}",
              child: Text(
                "${approver.firstName} ${approver.lastName}" ?? '',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              final selectedApprover = controller.approverListData.firstWhere(
                    (approvers) => "${approvers.firstName} ${approvers.lastName}" == value,
                orElse: () => controller.approverListData.first,
              );
              controller.id.value = selectedApprover.id ?? 0;
              controller.submitTO.value = "${selectedApprover.firstName} ${selectedApprover.lastName}" ?? "";
            }
            print(
                "changed approver name ::::: ${controller.submitTO.value} changed approver id ::::: ${controller.id.value}");
          },
          buttonStyleData: ButtonStyleData(
            height: 50,
            width: double.infinity,
            padding: const EdgeInsets.only(left: 14, right: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.black,
              ),
              color: Colors.white,
            ),
            elevation: 2,
          ),
          iconStyleData: const IconStyleData(
            icon: Icon(
              Icons.arrow_drop_down,
              color: Colors.black,
            ),
            iconSize: 25,
          ),
          dropdownStyleData: DropdownStyleData(
            maxHeight: 200,
            width: 380,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
            ),
            offset: const Offset(0, -5),
            scrollbarTheme: ScrollbarThemeData(
              radius: const Radius.circular(40),
              thickness: MaterialStateProperty.all<double>(2),
              thumbVisibility: MaterialStateProperty.all<bool>(true),
              thumbColor: MaterialStateProperty.all(Colors.grey[600]),
              // Scrollbar color
              trackColor: MaterialStateProperty.all(Colors.grey[200]),
              // Track color
              trackBorderColor: MaterialStateProperty.all(Colors.grey[300]),
              // Border color
              crossAxisMargin: 4,
              // Distance from edge
              mainAxisMargin: 6, // Top/bottom padding
            ),
          ),
          menuItemStyleData: const MenuItemStyleData(
            height: 40,
            padding: EdgeInsets.only(left: 14, right: 14),
          ),
        ),
      );
    });
  }
  Widget _buildReasonSelectDropDown() {
    return Obx(
            () {
          return DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              isExpanded: true,
              alignment: Alignment.center,
              hint: const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Select Leave Reason',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              value: controller.selectedReason.value.isEmpty
                  ? null
                  : controller.selectedReason.value,
              items: controller.reasonList.map((reason) {
                return DropdownMenuItem<String>(
                  value: reason,
                  child: Text(
                    reason,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  controller.selectedReason.value = value;
                  controller.errorMessage.value = "";
                }
              },
              buttonStyleData: ButtonStyleData(
                height: 50,
                width: double.infinity,
                padding: const EdgeInsets.only(left: 14, right: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.black,
                  ),
                  color: Colors.white,
                ),
                elevation: 2,
              ),
              iconStyleData: const IconStyleData(
                icon: Icon(
                  Icons.arrow_drop_down,
                  color: Colors.black,
                ),
                iconSize: 25,
              ),
              dropdownStyleData: DropdownStyleData(
                maxHeight: 200,
                width: 380,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white,
                ),
                offset: const Offset(0, -5),
                scrollbarTheme: ScrollbarThemeData(
                  radius: const Radius.circular(40),
                  thickness: MaterialStateProperty.all<double>(2),
                  thumbVisibility: MaterialStateProperty.all<bool>(true),
                  thumbColor: MaterialStateProperty.all(Colors.grey[600]),
                  // Scrollbar color
                  trackColor: MaterialStateProperty.all(Colors.grey[200]),
                  // Track color
                  trackBorderColor: MaterialStateProperty.all(Colors.grey[300]),
                  // Border color
                  crossAxisMargin: 4,
                  // Distance from edge
                  mainAxisMargin: 6, // Top/bottom padding
                ),
              ),
              menuItemStyleData: const MenuItemStyleData(
                height: 40,
                padding: EdgeInsets.only(left: 14, right: 14),
              ),
            ),
          );
        }
    );
  }
  // Widget _buildReasonSelectDropDown(){
  //   return DropdownButtonFormField<String>(
  //     decoration: const InputDecoration(
  //       border: OutlineInputBorder(),
  //       fillColor: Colors.white,
  //       filled: true,
  //     ),
  //     hint: const Text("Select Reason"),
  //     value: controller.selectedReason.value.isEmpty
  //         ? null
  //         : controller.selectedReason.value,
  //     items: controller.reasonList.map((reason) {
  //       return DropdownMenuItem<String>(
  //         value: reason,
  //         child: Text(reason),
  //       );
  //     }).toList(),
  //     onChanged: (value) {
  //       if (value != null) {
  //         controller.selectedReason.value = value;
  //         controller.errorMessage.value = "";
  //       }
  //     },
  //   );
  // }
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
                  hint: "Select From Date",
                  hintStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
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
                  suffixIcon: const Icon(Icons.calendar_today,size: 20,),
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
                  hint: "Select To Date",
                  hintStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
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
                  suffixIcon: const Icon(Icons.calendar_today,size: 20,),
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
                hint: "Select In Time",
                hintStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
                controller: controller.inTimeController,
                readOnly: true,
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                    builder: (context, child) {
                      return MediaQuery(data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),child: child!,);
                    },
                  );

                  if (picked != null) {
                    var x = controller.formatTo12Hour(picked!);
                    controller.inTimeController.text =
                        x;
                    controller.errorMessage.value = "";
                  }
                },
                suffixIcon: const Icon(Icons.access_time,size: 20,),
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
                  hint: "Select Out Time",
                  hintStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                  controller: controller.outTimeController,
                  readOnly: true,
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                      builder: (context, child) {
                        return MediaQuery(data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),child: child!,);
                      },
                    );
                    if (picked != null) {
                      var x = controller.formatTo12Hour(picked!);
                      controller.outTimeController.text =
                          x;
                      controller.errorMessage.value = "";
                    }
                  },
                  suffixIcon: const Icon(Icons.access_time,size: 20,),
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
    return Obx(() {
      return !controller.isSendingRequest.value ? Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              controller.validateAndSubmitLeaveRequest();
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.Purple),
            child: Text("Submit",
                style: AppFonts.Inter.copyWith(color: Colors.white)),
          )  ,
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
      ) : const Center(child: CircularProgressIndicator()) ;
    },);
  }
}
