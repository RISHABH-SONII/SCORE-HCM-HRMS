import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/screens/admin_access/leave_list_for_approver/leave_list_for_approver_controller.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;

class LeaveApproveController extends GetxController {
  late final Map<String, dynamic> fetchedJson;

  LeaveListForApproverController listController = Get.find();

  final RxBool isCompOffLeave = false.obs;

  final SecureStorage _secureStorage = SecureStorage();

  TextEditingController leaveRequestIdController = TextEditingController();
  TextEditingController employeeNameController = TextEditingController();
  TextEditingController employeeIdController = TextEditingController();
  TextEditingController employeeNoController = TextEditingController();
  TextEditingController appliedDateController = TextEditingController();
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController compOffDateController = TextEditingController();

  TextEditingController leaveTypeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  TextEditingController approveReasonController = TextEditingController();
  TextEditingController rejectReasonController = TextEditingController();

  @override
  void onInit() async {
    super.onInit();
    fetchedJson = await Get.arguments;
    await assigner();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
    leaveRequestIdController.clear();
    employeeNameController.clear();
    employeeIdController.clear();
    employeeNoController.clear();
    appliedDateController.clear();
    fromDateController.clear();
    toDateController.clear();
    compOffDateController.clear();
    leaveTypeController.clear();
    reasonController.clear();
    descriptionController.clear();
    isCompOffLeave.value = false;
  }

  Future<void> assigner() async {
    leaveRequestIdController.text = fetchedJson["leaveId"].toString();
    employeeNameController.text = fetchedJson["employeeName"];
    employeeIdController.text = fetchedJson["employeeId"].toString();
    employeeNoController.text = fetchedJson["employeeNo"];
    appliedDateController.text =
        _formatDate(fetchedJson["leaveApplyDate"].toString());
    fromDateController.text =
        _formatDate(fetchedJson["leaveFromDate"].toString());
    toDateController.text = _formatDate(fetchedJson["leaveToDate"].toString());

    final compOffDate = fetchedJson["compOffAgainstDate"];
    isCompOffLeave.value = compOffDate != null; // Only true if date exists

    if (isCompOffLeave.value) {
      compOffDateController.text = _formatDate(compOffDate);
    } else {
      compOffDateController.clear(); // Ensure field is empty
    }
    leaveTypeController.text = fetchedJson["leaveType"];
    reasonController.text = fetchedJson["reasonForLeave"];
    descriptionController.text = fetchedJson["description"];
  }

  void valueReducer() async {
    leaveRequestIdController.clear();
    employeeNameController.clear();
    employeeIdController.clear();
    employeeNoController.clear();
    appliedDateController.clear();
    fromDateController.clear();
    toDateController.clear();
    compOffDateController.clear();
    leaveTypeController.clear();
    reasonController.clear();
    descriptionController.clear();
    isCompOffLeave.value = false;
  }

  String _formatDate(dynamic date) {
    if (date == null || date == 0 || (date is String && date.isEmpty)) {
      return '';
    }

    try {
      final timestamp = int.tryParse(date.toString());
      if (timestamp == null || timestamp == 0) return '';

      return DateFormat('dd/MM/yy').format(
        DateTime.fromMillisecondsSinceEpoch(timestamp),
      );
    } catch (e) {
      return ''; // Fail silently
    }
  }

  Future<void> approveLeaveRequest(String requestId) async {
    String reason = approveReasonController.text;
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
      return;
    }
    if (requestId == null) {
      _handleError("Request Id Not Found");
      return;
    }
    DialogHelper.showLoading();
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.approveLeaveRequestAndroid(requestId, reason)),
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
      final status = json["success"]?.toString() == "true";

      if (status) {
        approveReasonController.clear();
        listController.fetchLeaveList(showLoader: false);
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
      approveReasonController.clear();
      await _handleError("Something went wrong: ${e.toString()}");
    }
  }

  Future<void> rejectLeaveRequest(String requestId) async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
    }

    DialogHelper.showLoading();

    try {
      final body = jsonEncode({
        "leaveId": requestId,
        "reason": rejectReasonController.text.toString()
      });

      final response = await http
          .post(Uri.parse(ApiUrls.rejectLeaveRequestAndroid),
              headers: {"Content-Type": "application/json", "Cookie": cookie},
              body: body)
          .timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError("Rejecting Request Failed: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No Message from server";
      final status = json["success"]?.toString() == "true";

      if (status) {
        listController.fetchLeaveList(showLoader: false);
        Get.back();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
      } else {
        SnackbarHelper.showSnackbar(
            title: "Rejecting Request Failed", message: message);
      }
    } on TimeoutException {
      _handleError("Request timed out");
    } on http.ClientException catch (e) {
      _handleError("Network error: ${e.message}");
    } on FormatException {
      _handleError("Invalid server response");
    } catch (e) {
      rejectReasonController.clear();
      _handleError("Something went wrong: ${e.toString()}");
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
