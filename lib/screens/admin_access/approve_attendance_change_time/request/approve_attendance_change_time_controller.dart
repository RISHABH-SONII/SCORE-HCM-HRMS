import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/screens/admin_access/approve_attendance_change_time/requestList/approve_attendance_change_time_list_controller.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;

class ApproveAttendanceChangeTimeController extends GetxController {
  late final Map<String, dynamic> fetchedJson;

  ApproveAttendanceChangeTimeListController listController = Get.find();

  final SecureStorage _secureStorage = SecureStorage();

  TextEditingController employeeNameController = TextEditingController();
  TextEditingController employeeNoController = TextEditingController();
  TextEditingController employeeIdController = TextEditingController();

  TextEditingController dateController = TextEditingController();
  TextEditingController inTimeController = TextEditingController();
  TextEditingController outTimeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController requestIdController = TextEditingController();

  TextEditingController rejectReasonController = TextEditingController();

  RxString reqId = "".obs;

  @override
  void onInit() async {
    super.onInit();
    fetchedJson = await Get.arguments;
    await valueAssigner();
  }

  Future<void> valueAssigner() async {
    int timestamp = int.tryParse(fetchedJson["date"]) ?? 0;
    DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    String formattedDate = DateFormat('dd-MM-yyyy').format(date);

    dateController.text = formattedDate;
    //assign
    reqId.value = fetchedJson["requestId"] ?? "";
    requestIdController.text = reqId.value;
    inTimeController.text = fetchedJson["inTime"] ?? "";
    outTimeController.text = fetchedJson["outTime"] ?? "";
    reasonController.text = fetchedJson["reason"] ?? "";
    descriptionController.text = fetchedJson["description"] ?? "";

    employeeIdController.text = fetchedJson["employeeId"] ?? "0";
    employeeNameController.text = fetchedJson["employeeName"] ?? "";
    employeeNoController.text = fetchedJson["employeeNo"] ?? "";
  }

  void valueReducer() async {
    reqId.value = "";
    requestIdController.text = reqId.value;
    dateController.text = "";
    inTimeController.text = "";
    outTimeController.text = "";
    reasonController.text = "";
    descriptionController.text = "";

    employeeIdController.text = "0";
    employeeNameController.text = "";
    employeeNoController.text = "";
  }

  Future<void> approveAttendanceChangeTimeRequest(String requestId) async {
    try {
      final cookie = await _secureStorage.readSecureData("cookie");
      if(cookie == null || cookie.isEmpty){
        await _handleError("Authentication cookie not found");
      }

      DialogHelper.showLoading();

      final response = await http.get(
        Uri.parse(ApiUrls.approveSingleAttendanceChangeRequest(requestId)),
        headers: {
          "Cookie": cookie,
        },
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if(response.statusCode != 200){
        await _handleError("Failed to approve request : HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No message from server";
      final status = json["success"]?.toString() == "true";

      if(status){
        valueReducer();
        listController.fetchRequestList(showLoader: false);
        Get.back();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
      }else{
        SnackbarHelper.showSnackbar(title: "Failed", message: message);
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      await _handleError("Something went wrong: ${e.toString()}");
    }
  }

  Future<void> rejectAttendanceChangeTimeRequest(String requestId) async {
    try {
      final cookie = await _secureStorage.readSecureData("cookie");
      if(cookie == null || cookie.isEmpty){
        await _handleError("Authentication cookie not found");
        return;
      }

      if(requestId == null || requestId.isEmpty){
        await _handleError("Request not found");
        return;
      }

      DialogHelper.showLoading();

      final body = jsonEncode({
        "id":requestId,
        "reason":rejectReasonController.text,
      });

      final response = await http.post(
        Uri.parse(ApiUrls.rejectSingleAttendanceChangeRequest),
        headers: {
          "Cookie": cookie,
        },
        body: body,
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if(response.statusCode != 200){
        await _handleError("Failed to reject request : HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No message from server";
      final status = json["success"]?.toString() == "true";

      if(status){
        valueReducer();
        listController.fetchRequestList(showLoader: false);
        Get.back();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
      }else{
        SnackbarHelper.showSnackbar(title: "Failed", message: message);
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      await _handleError("Something went wrong: ${e.toString()}");
    }
  }

  Future<void> _handleError(String message) async {
    SnackbarHelper.showSnackbar(title: "Failed", message: message);
  }
}
