import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/get_leaveType_response/get_leaveType_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';


class ApplyLeaveController extends GetxController {
  LeaveTypeResponse? leaveResonse;
  RxString leaveDays = ''.obs;
  final List<String> leaveDurationOptions = ['Full Day Leave', 'Half Day Leave'];
  RxString selectedLeaveDuration = ''.obs;



  @override
  void onInit() {
 //   getCookie();
    super.onInit();
    applyLeaveGetApi();
  }

  Future<void> getCookie() async {
    try {
      headerCookie = await SecureStorage().readSecureData("cookie");
      print("Cookie retrieved: $headerCookie");
    } catch (e) {
      print("Failed to retrieve cookie: $e");
    }
  }
  var isLoading = false.obs;
  var approverID = 0.obs;
  String headerCookie = '';
  var submitTO = "".obs;
  var isApiDataFetched = false.obs;
  var errorMessage = "".obs;
  RxString selectedLeaveType = ''.obs;
  var selectedLeaveTypeIndex = 0.obs;
  RxInt selectedReasonId = 0.obs;
  RxInt selectedleaveTypeId = 0.obs;
  var selectedLeaveReasonId = 0.obs;
  var showFromDateError = false.obs;
  var showToDateError = false.obs;
  var showLeaveTypeError = false.obs;
  var showLeaveDurationError = false.obs;
  var extraLeaveAppliedMessage = ''.obs;

  //List for selected leave reason
  var selectedReason = ''.obs;
  List<LeaveMasterList> leaveTypes = [];
  List<ApproverList> approverListData = [];
  LeaveTypeResponse? leaveResponse;

  // Controllers for text fields
  final fromDateController = TextEditingController();
  final toDateController = TextEditingController();
  final compOffController = TextEditingController();
  final reasonController = TextEditingController();
  final descriptionController = TextEditingController();
  final contactPersonController = TextEditingController();
  final contactNumberController = TextEditingController();
  final contactAddressController = TextEditingController();

  List<Map<String, dynamic>> allReasons = []; // for reason ↔ leaveType mapping
  void setLeaveDuration(String value) {
    selectedLeaveDuration.value = value;
  }

  Future<void> selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      // Format the selected date as 'dd/MM/yy'
      String formattedDate = DateFormat('dd/MM/yy').format(pickedDate);
      controller.text = formattedDate;
    }
    print("date controller value ${fromDateController.text}");
    print("date controller value ${toDateController.text}");
  }

  Future<void> applyLeaveGetApi() async {
    headerCookie = await SecureStorage().readSecureData("cookie");

    final url = Uri.parse(ApiUrls.applayForLeaveAndroid);
    final headers = {
      'Cookie': headerCookie,
    };

    try {
      print("Sending request to: $url");
      final response = await http.get(url, headers: headers);

      print("Response status before Success: ${response.statusCode}");

      if (response.statusCode == 200) {
        print("Response body: ${response.body}");

        leaveResponse = LeaveTypeResponse.fromJson(json.decode(response.body));

        if (leaveResponse != null && leaveResponse!.success == true) {
          leaveTypes = leaveResponse!.leaveMasterList ?? [];
          approverListData = leaveResponse?.approverList ?? [];

          print("LeaveType fetched from api ::: ${leaveResponse!.leaveMasterList?.map((e) => e.toString()).toList() ?? 'Empty'}");
          print("approverDetails fetched from api ::: ${leaveResponse!.approverList?.toString() ?? 'No Approver'}");

          if (approverListData.isNotEmpty) {
            approverID.value = approverListData.first.approverId ?? 0;
            submitTO.value = approverListData.first.approverName ?? "";
          }
          allReasons.clear();
          print("Leave Types Count: ${leaveTypes.length}");
          print("All Reasons Count: ${allReasons.length}");
          print("Default Leave Type: ${selectedLeaveType.value}");
          print("Default Reason: ${selectedReason.value}");
          print("Approver ID: ${approverListData.first.approverId}");
          print("Approver Name: ${approverListData.first.approverName}");
        } else {
          print("API success flag is false or response is null");
          throw Exception("Invalid response structure");
        }

        update();
      } else {
        print("Server error: ${response.statusCode}");
        update();
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      print("Exception caught: $e");
      print("Stack trace: $stackTrace");
      update();
    }
  }
  Future<void> getInfoApi() async {
    try {
      print("Calling API...");
      headerCookie = await SecureStorage().readSecureData("cookie");

      final url = Uri.parse(ApiUrls.leaveInfoAndroid);
      final headers = {
        'Content-Type': 'application/json',
        'Cookie': headerCookie,
      };

      final isHalfDay = selectedLeaveDuration.value == "Half Day Leave" ? true : false;
      print("selectedType :: $isHalfDay");

      final body = {
        "leaveId": selectedleaveTypeId.value.toString(),
        "fromDate": fromDateController.text,
        "toDate": toDateController.text,
        "leaveType": isHalfDay,
      };

      print("Request Body: $body");

      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        print("leaveInfoAndroid API Response: ${response.body}");
        final responseData = jsonDecode(response.body);
        if(responseData['success'] == false){
          SnackbarHelper.showSnackbar(title: "Leave Status", message: responseData["message"]);
          leaveDays.value = "0.0";
          extraLeaveAppliedMessage.value = responseData['message'];
          isApiDataFetched.value = false; // Prevent submission
          return;
        }
        else{
          leaveDays.value = responseData['data']['Number of leave days'].toString();
          SnackbarHelper.showSnackbar(title: "Leave Status", message: responseData["message"]);
          print("Number of leave days :: ${leaveDays.value}");
          isApiDataFetched.value = true;
        }
      } else {
        print("leaveInfoAndroid API Error: ${response.statusCode} ${response.reasonPhrase}");
        isApiDataFetched.value = false;
      }
    } catch (e) {
      print("Exception during leaveInfoAndroid API call: $e");
      isApiDataFetched.value = false;
    }
  }

  Future<void> submitLeaveRequest() async {

    if (leaveDays.value == "0.0" && extraLeaveAppliedMessage.isNotEmpty) {
      SnackbarHelper.showSnackbar(
        title: "Error",
        message: "${extraLeaveAppliedMessage.value.toString()}",
        backgroundColor: Colors.deepOrangeAccent,
      );
      return;
    }
    headerCookie = await SecureStorage().readSecureData("cookie");

    var url = Uri.parse(ApiUrls.saveLeaveRequestAndroid);

    var headers = {
      'Content-Type': 'application/json',
      'Cookie':headerCookie
    };



    var body = jsonEncode({
      "fromDate": fromDateController.text,
      "toDate": toDateController.text,
      "comOffDate":compOffController.text,
      "reasonId": selectedReasonId.value.toString(),
      "leaveId": selectedleaveTypeId.value.toString(),
      "noOfDays":leaveDays.value,
      "contactAddress": contactAddressController.text,
      "contactPersonName": contactPersonController.text,
      "contactPersonNo": contactNumberController.text,
      "description": descriptionController.text,
      "approverId": approverID.value.toString(),
    });
    print("sending body:: ${body}");

    try {
      // Send POST request
      var response = await http.post(url, headers: headers, body: body);
      print("Apply For Leave Api Response Status Code :: ${response.statusCode}");
      final responseData = jsonDecode(response.body);
      // Check if the request was successful
      if (response.statusCode == 200) {
        if (responseData["success"] == true) {
          SnackbarHelper.showSnackbar(
              title: "Success",
              message: "${responseData["message"]}"
          );
          Get.offNamed(Routes.homeScreen);
        } else {
          SnackbarHelper.showSnackbar(
              title: "Error",
              message: "${responseData["message"]}",
          );
        }
      } else {
        print('Failed to send leave request: ${response.statusCode}');
        SnackbarHelper.showSnackbar(title: "Error", message: "${responseData['message']}");
      }
    } catch (e) {
      print('Error: $e');
      SnackbarHelper.showSnackbar(title: "Error", message: "Something went wrong try after sometime.");
    }
  }


  void resetAllSelections() {
    fromDateController.clear();
    toDateController.clear();
    reasonController.clear();
    descriptionController.clear();
    contactPersonController.clear();
    contactNumberController.clear();
    contactAddressController.clear();
    compOffController.clear();

    selectedLeaveType.value = "";
    selectedReason.value = "";
    errorMessage.value = '';
    selectedReasonId.value = 0;
    selectedLeaveTypeIndex.value = 0;
    showFromDateError.value = false;
    showToDateError.value = false;
    isApiDataFetched.value = false;

    update();
  }

  void resetWhenDateChanged(){
    selectedLeaveType.value = '';
    //selectedLeaveTypeIndex.value = -1;
    selectedleaveTypeId.value = 0;
    selectedReason.value = '';
    selectedReasonId.value = 0;
    isApiDataFetched.value = false;
    extraLeaveAppliedMessage.value = '';
    selectedLeaveDuration.value = '';
    errorMessage.value = '';
    update();
  }
  void validateAndSubmitLeaveRequest() {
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

    if (selectedLeaveType.value.isEmpty) {
      errorMessage.value = "Please select Leave Type";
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
    // Check if leave days are valid (not 0.0)
    if (leaveDays.value == "0.0" && extraLeaveAppliedMessage.isNotEmpty) {
      errorMessage.value = "${extraLeaveAppliedMessage.value.toString()}";
      return;
    }

    // If compensatory off is selected, validate that date
    if (selectedLeaveType.value == "Compensatory Off" && compOffController.text.isEmpty) {
      errorMessage.value = "Please select Compensatory Off date";
      return;
    }

    if (!isApiDataFetched.value) {
      errorMessage.value = "Please verify your leave details first";
      return;
    }

    // All validations passed
    submitLeaveRequest();
  }

}
