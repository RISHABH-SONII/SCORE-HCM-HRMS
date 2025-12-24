import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/leave_request_list_response_for_approver/leave_request_list_response_for_approver.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:http/http.dart' as http;
import 'package:score_hcm/utils/snackbar_helper.dart';

class LeaveListForApproverController extends GetxController {
  final SecureStorage _secureStorage = SecureStorage();

  LeaveRequestListResponseForApprover? leaveRequestListResponse;
  RxList<LeaveRequestList> leaveRequestList = <LeaveRequestList>[].obs;

  final RxList<int> selectedRequestIds = <int>[].obs;

  bool isSelected(int requestId) => selectedRequestIds.contains(requestId);

  TextEditingController multipleReqApprovalReason = TextEditingController();
  TextEditingController multipleReqRejectionReason = TextEditingController();

  bool get areAllSelected =>
      leaveRequestList.isNotEmpty &&
      selectedRequestIds.length == leaveRequestList.length;

  @override
  void onInit() {
    super.onInit();
    fetchLeaveList();
  }

  String formatDate(String? timestamp) {
    if (timestamp == null) return '-';
    try {
      final date = DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
      return DateFormat('dd MMM yyyy').format(date);
    } catch (e) {
      return '-';
    }
  }

  void toggleSelection(int requestId) {
    selectedRequestIds.contains(requestId)
        ? selectedRequestIds.remove(requestId)
        : selectedRequestIds.add(requestId);
  }

  void toggleSelectAll() {
    areAllSelected
        ? selectedRequestIds.clear()
        : selectedRequestIds.value =
            leaveRequestList.map((item) => item.leaveId ?? 0).toList();
  }

  Future<void> approveMultipleLeaveRequest() async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
      return;
    }

    DialogHelper.showLoading();

    try {
      final commaSeparetedList = selectedRequestIds.join(',');
      final body = jsonEncode({
        "reason": multipleReqApprovalReason.text,
        "leaveIds": commaSeparetedList
      });

      final response = await http
          .post(
            Uri.parse(ApiUrls.approveMultipleLeaveRequest),
            headers: {
              "Content-Type": "application/json",
              "Cookie": cookie,
            },
            body: body,
          )
          .timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError("Approval failed: HTTP ${response.statusCode}");
        return;
      }
      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No Message from server";
      final status = json["success"]?.toString() ?? "false";

      if (status == "true") {
        SnackbarHelper.showSnackbar(title: "Success", message: message);
        selectedRequestIds.clear();
        await fetchLeaveList(showLoader: false);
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
      await _handleError("Something went wrong: ${e.toString()}");
    }
  }

  Future<void> rejectMultipleLeaveRequest() async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
      return;
    }

    DialogHelper.showLoading();

    try {
      final body = jsonEncode({
        "leaveIds": selectedRequestIds.join(','),
        "reason": multipleReqRejectionReason.text
      });
      final response = await http.post(
        Uri.parse(ApiUrls.rejectMultipleLeaveRequestAndroid),
        headers: {
          "Content-Type": "application/json",
          "Cookie": cookie,
        },
        body: body,
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if(response.statusCode != 200){
        await _handleError("Rejecting Request Failed: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No Message from server";
      final status = json["success"]?.toString() ?? "false";

      if(status == "true"){
        selectedRequestIds.clear();
        multipleReqRejectionReason.clear();
        SnackbarHelper.showSnackbar(title: "Success", message: message); // optional
        await fetchLeaveList(showLoader: false);
      }else{
        SnackbarHelper.showSnackbar(title: "Rejecting Request Failed", message: message);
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

  Future<void> fetchLeaveList({bool showLoader = true}) async {
    final employeeId =
        int.tryParse(await _secureStorage.readSecureData("employeeId"));
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      DialogHelper.dismissDialog();
      _handleError("Authentication cookie not found");
      return;
    }

    if (employeeId == null) {
      DialogHelper.dismissDialog();
      _handleError("Employee Id not found");
      return;
    }
    print("employeeId ::: $employeeId");

    // Show loading indicator
    if (showLoader) DialogHelper.showLoading();

    try {
      final response = await http.get(
        Uri.parse(ApiUrls.getLeaveRequestListAndroid(employeeId)),
        headers: {
          'Cookie': cookie,
        },
      ).timeout(const Duration(seconds: 5));

      if (showLoader) DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError("Failed to fetch leave list: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final status = json["success"]?.toString() == "true";

      if (status) {
        leaveRequestListResponse =
            LeaveRequestListResponseForApprover.fromJson(json);
        leaveRequestList.assignAll(
          leaveRequestListResponse?.leaveRequestList ?? [],
        );
      } else {
        _handleError("Failed to fetch leave list");
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      await _handleError("Error in fetching leave list for approver :: $e");
      print("Error in fetching leave list for approver :: $e");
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
