import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/approver_list_response/approver_list_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:score_hcm/utils/snackbar_helper.dart';

// import '../../../network/response_models/get_leaveType_response/get_leaveType_response.dart';

class AttendanceRegularizationController extends GetxController{

  ApproverListResponse? approverListResponse;

  @override
  void onInit() {
    super.onInit();
    fetchApproversList();
  }

  String headerCookie = '';
  var showFromDateError = false.obs;
  var showToDateError = false.obs;
  RxBool showInTimeError = false.obs;
  RxBool showOutTimeError = false.obs;

  var selectedReason = ''.obs;
  var errorMessage = "".obs;
  var id = 0.obs;
  var lastName = "".obs;
  var firstName = "".obs;
  var employeeNumber = "".obs;
  var submitTO = "".obs;
  var isSendingRequest = false.obs;



  final fromDateController = TextEditingController();
  final toDateController = TextEditingController();
  final inTimeController = TextEditingController();
  final outTimeController = TextEditingController();
  final descriptionController = TextEditingController();


  List<String> reasonList = [
    "Training",
    "Out Duty",
    "System Error",
    "Skipped In Time",
    "Skipped Out Time",
    "Work From Home",
  ];

  RxList<Data> approverListData = <Data>[].obs;

  String formatTo12Hour(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }


  Future<String> selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd/MM/yy').format(pickedDate);
      return formattedDate;
    }
    else{
      return "";
    }
  }

  Future<void> fetchApproversList() async{
    headerCookie = await SecureStorage().readSecureData("cookie");

    final url = Uri.parse(ApiUrls.fetchApproverList);
    final headers = {
      'Cookie': headerCookie,
    };

    try{
      print("Sending request to : $url");
      final response = await http.get(url,headers:headers);

      print("Response status before Success: ${response.statusCode}");

      if(response.statusCode == 200){
        print("Response body: ${response.body}");

        approverListResponse = ApproverListResponse.fromJson(json.decode(response.body));

        if(approverListResponse != null && approverListResponse!.success == true){
          approverListData.assignAll(approverListResponse?.data ?? []);
          id.value = approverListResponse?.data?.first.id ?? 0;
          firstName.value = approverListResponse?.data?.first.firstName ?? "";
          lastName.value = approverListResponse?.data?.first.lastName ?? "";
          employeeNumber.value = approverListResponse?.data?.first.employeeNumber ?? "";
          submitTO.value = "${firstName.value} ${lastName.value}";
        }
      }
      else{
        print("Getting error while calling fetchApproverList api response code: ${response.statusCode}");
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    }
    catch(e){
      throw Exception(e);
    }
  }

  void resetWhenDateChanged() {
    // submitToController.clear();
    descriptionController.clear();
    selectedReason.value = "";
    showFromDateError.value = false;
    showToDateError.value = false;
    errorMessage.value = "";
    update();
  }
  void resetAllSelections() {
    fromDateController.clear();
    toDateController.clear();
    // submitToController.clear();
    descriptionController.clear();
    selectedReason.value = "";
    errorMessage.value = "";
    showFromDateError.value = false;
    showToDateError.value = false;
    showInTimeError.value = false;
    showOutTimeError.value = false;
    update();
  }

  void validateAndSubmitAttendanceRequest() {
    // Clear previous error
    errorMessage.value = "";

    // Check required fields
    if (fromDateController.text.isEmpty) {
      showFromDateError.value = true;
      errorMessage.value = "Please select From Date";
      return;
    }

    if (toDateController.text.isEmpty) {
      showToDateError.value = true;
      errorMessage.value = "Please select To Date";
      return;
    }

    if (inTimeController.text.isEmpty) {
      showInTimeError.value = true;
      errorMessage.value = "Please select In Time";
      return;
    }

    if (outTimeController.text.isEmpty) {
      showOutTimeError.value = true;
      errorMessage.value = "Please select Out Time";
      return;
    }

    if (selectedReason.value.isEmpty) {
      errorMessage.value = "Please select Reason";
      return;
    }

    if (submitTO.value.isEmpty) {
      errorMessage.value = "Submit To information is missing";
      return;
    }

    // All validations passed
    submitAttendanceRegularizationRequest();
  }

  Future<void> submitAttendanceRegularizationRequest() async {
    isSendingRequest.value = true;

    print("id :: ${id.value}");
    print("fromDate :: ${fromDateController.text}");
    print("toDate :: ${toDateController.text}");
    print("inTime :: ${inTimeController.text}");
    print("outTime :: ${outTimeController.text}");
    print("description :: ${descriptionController.text}");
    print("reason :: ${selectedReason.value}");
    print("employeeNumber :: ${employeeNumber.value}");
    
    final url = Uri.parse(ApiUrls.requestForAttendanceRegularization);

    var headers = {
      "Content-Type" : "application/json",
      "Cookie" : headerCookie
    };

    var body = jsonEncode({
      "id":"${id.value}",
      "Fromdate":fromDateController.text,
      "Todate":toDateController.text,
      "Intime":inTimeController.text,
      "Outtime":outTimeController.text,
      "Decscription":descriptionController.text,
      "Reason":selectedReason.value
    });

    print("request body for regularization api ::: ${body}");

    try{
      final response = await http.post(url,headers: headers,body: body);
      final responseData = jsonDecode(response.body);
      print("ResponseData ::: $responseData");
      if(response.statusCode == 200 ){
        if (responseData["success"] == true) {
          SnackbarHelper.showSnackbar(
              title: "Success",
              message: "${responseData["message"]}"
          );
          isSendingRequest.value = false;
          Get.offNamed(Routes.homeScreen);
        } else {
          isSendingRequest.value = false;
          SnackbarHelper.showSnackbar(
              title: "Attendance Status",
              message: "${responseData["message"]}",
          );
        }
      }else{
        print('Failed to send leave request: ${response.statusCode}');
        isSendingRequest.value = false;
        SnackbarHelper.showSnackbar(title: "Error", message: "${responseData['message']}");
      }
    }catch(e){
      print('Error: $e');
      isSendingRequest.value = false;
      SnackbarHelper.showSnackbar(title: "Error", message: "Something went wrong try after sometime.");
    }
  }
}