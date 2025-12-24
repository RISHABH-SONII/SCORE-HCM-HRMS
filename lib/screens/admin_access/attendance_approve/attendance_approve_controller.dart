import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/attendance_outFencing_listResponse/attendance_outFencing_listResponse.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/screens/admin_access/attendance_list_for_approver/attendance_list_for_approver_controller.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:http/http.dart' as http;

import '../../../utils/snackbar_helper.dart';

class AttendanceApproveController extends GetxController {

  late final Map<String,dynamic> fetchedJson;

  AttendanceListForApproverController listController = Get.find();
  final SecureStorage _secureStorage = SecureStorage();

  TextEditingController employeeNameController = TextEditingController();
  TextEditingController employeeNoController = TextEditingController();
  TextEditingController employeeIdController = TextEditingController();

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController inTimeController = TextEditingController();
  TextEditingController outTimeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController requestIdController = TextEditingController();

  TextEditingController rejectReasonController = TextEditingController();

  RxString reqId = "".obs;

  RxList<AttendanceOutFencingList> attendanceOutFencingList =
      <AttendanceOutFencingList>[].obs;

  @override
  void onInit() async {
    super.onInit();
    fetchedJson = await Get.arguments;
    await valueAssigner();
  }

  Future<void> valueAssigner() async {

    attendanceOutFencingList.assignAll(fetchedJson["outFencingRecord"] ?? []);
    int timestamp = int.tryParse(fetchedJson["date"]) ?? 0;
    DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    String formattedDate = DateFormat('dd-MM-yyyy').format(date);

    //assign
    reqId.value = fetchedJson["requestId"] ?? "";
    requestIdController.text = reqId.value;
    fromDateController.text = formattedDate;
    toDateController.text = formattedDate;
    inTimeController.text = fetchedJson["inTime"] ?? "";
    outTimeController.text = fetchedJson["outTime"] ?? "";
    reasonController.text = fetchedJson["reason"] ?? "";
    descriptionController.text = fetchedJson["description"] ?? "";

    employeeIdController.text = fetchedJson["employeeId"] ?? "0";
    employeeNameController.text = fetchedJson["employeeName"] ?? "";
    employeeNoController.text =fetchedJson["employeeNo"] ?? "";
  }

  void valueReducer() async{
    attendanceOutFencingList.clear();
    int timestamp = 0;
    DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    String formattedDate = DateFormat('dd-MM-yyyy').format(date);

    reqId.value = "";
    requestIdController.text = reqId.value;
    fromDateController.text = formattedDate;
    toDateController.text = formattedDate;
    inTimeController.text = "";
    outTimeController.text = "";
    reasonController.text = "";
    descriptionController.text = "";

    employeeIdController.text = "0";
    employeeNameController.text = "";
    employeeNoController.text = "";
  }

  Future<void> approveAttendanceRequest(String requestId) async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
      return;
    }
    if (requestId == null || requestId.isEmpty) {
      _handleError("Request Id Not Found");
      return;
    }
    DialogHelper.showLoading();
    try {
      print("requestId in specific screen ::: $requestId");
      final response = await http.post(
        Uri.parse(ApiUrls.approveAttendanceRequestAndroid(requestId)),
        headers: {
          "Cookie": cookie,
        },
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError("Approval failed: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No Message from server";
      final status = json["success"]?.toString() ?? "false";

      if (status == "true") {
        listController.fetchAttendanceList(showLoader: false);
        Get.back();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
      } else {
        SnackbarHelper.showSnackbar(title: "Approval Failed", message: message);
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      _handleError("Something went wrong: ${e.toString()}");
    }
  }

  Future<void> rejectAttendanceRequest(String requestId) async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
    }
    if (requestId == null || requestId.isEmpty) {
      _handleError("RequestId Not Found");
    }

    DialogHelper.showLoading();

    try {
      final body =
          jsonEncode({"id": requestId, "reason": rejectReasonController.text});

      final response = await http
          .post(
            Uri.parse(ApiUrls.rejectAttendanceRequestAndroid),
            headers: {
              "Content-Type": "application/json",
              "Cookie": cookie,
            },
            body: body,
          )
          .timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError("Rejecting Request Failed: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No Message from server";
      final status = json["success"]?.toString() ?? "false";

      rejectReasonController.clear();

      if (status == "true")
      {
        listController.fetchAttendanceList(showLoader: false);
        Get.back();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
      }
      else
      {
        SnackbarHelper.showSnackbar(title: "Rejecting Request Failed", message: message);
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error : ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      rejectReasonController.clear();
      await _handleError("Something went wrong : ${e.toString()}");
    }
  }

  Future<void> _handleError(String error) async {
    if (Get.isDialogOpen == true) {
      DialogHelper.dismissDialog();
    }
    SnackbarHelper.showSnackbar(
      title: "Error",
      message: error,
    );
  }
}
