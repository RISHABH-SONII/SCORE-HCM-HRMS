import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/change_time_attendance_request_reponse/change_time_attendance_request_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;

class ApproveAttendanceChangeTimeListController extends GetxController {
  final SecureStorage _secureStorage = SecureStorage();
  ChangeTimeAttendanceRequestList? changeTimeAttendanceRequestList;
  RxList<ChangeAttendanceRequestList> attendanceChangeRequestList =
      <ChangeAttendanceRequestList>[].obs;

  final RxList<int> selectedRequestIds = <int>[].obs;

  TextEditingController multipleReqRejectionReason = TextEditingController();

  bool isSelected(int requestId) => selectedRequestIds.contains(requestId);

  bool get areAllSelected =>
      attendanceChangeRequestList.isNotEmpty &&
      selectedRequestIds.length == attendanceChangeRequestList.length;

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
            attendanceChangeRequestList.map((item) => item.id ?? 0).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchRequestList();
  }

  Future<void> approveMultipleAttendanceChangeRequest() async {
    try {
      final cookie = await _secureStorage.readSecureData("cookie");
      if (cookie == null || cookie.isEmpty) {
        _handleError("Authentication cookie not found");
        return;
      }
      DialogHelper.showLoading();

      final body = jsonEncode({
        "changeAttendanceId": selectedRequestIds.join(','),
      });

      final response = await http
          .post(
        Uri.parse(ApiUrls.approveMultipleAttendanceChangeRequest),
        headers: {
          "Cookie": cookie,
          "Content-Type": "application/json",
        },
        body: body,
      )
          .timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        await _handleError(
            "Approval Request Failed: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No message from server";
      final status = json["success"]?.toString() == "true";

      if (status) {
        selectedRequestIds.clear();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
        await fetchRequestList(showLoader: false);
      } else {
        SnackbarHelper.showSnackbar(
            title: "Approval Request Failed", message: message);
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

  Future<void> rejectMultipleAttendanceChangeRequest() async {
    try {
      final cookie = await _secureStorage.readSecureData("cookie");
      if (cookie == null || cookie.isEmpty) {
        _handleError("Authentication cookie not found");
        return;
      }
      DialogHelper.showLoading();

      final body = jsonEncode({
        "changeAttendanceId": selectedRequestIds.join(','),
        "reason": multipleReqRejectionReason.text,
      });

      final response = await http
          .post(
            Uri.parse(ApiUrls.rejectMultipleAttendanceChangeRequest),
            headers: {
              "Cookie": cookie,
              "Content-Type": "application/json",
            },
            body: body,
          )
          .timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        await _handleError(
            "Approval Request Failed: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No message from server";
      final status = json["success"]?.toString() == "true";

      if (status) {
        selectedRequestIds.clear();
        SnackbarHelper.showSnackbar(title: "Success", message: message);
        await fetchRequestList(showLoader: false);
      } else {
        SnackbarHelper.showSnackbar(
            title: "Approval Request Failed", message: message);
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

  Future<void> fetchRequestList({bool showLoader = true}) async {
    try {
      final cookie = await _secureStorage.readSecureData("cookie");
      if (cookie == null || cookie.isEmpty) {
        await _handleError("Authentication cookie not found");
        return;
      }
      if (showLoader) DialogHelper.showLoading();
      final response = await http.get(
        Uri.parse(ApiUrls.attendanceChangeRequestListForApprover),
        headers: {
          "Cookie": cookie,
        },
      ).timeout(const Duration(seconds: 5));

      if (showLoader) DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        await _handleError(
            "Failed to fetch attendance change time request list: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final status = json["success"]?.toString() == "true";

      if (status) {
        changeTimeAttendanceRequestList =
            ChangeTimeAttendanceRequestList.fromJson(json);
        attendanceChangeRequestList.assignAll(
          changeTimeAttendanceRequestList?.changeAttendanceRequestList ?? [],
        );
      } else {
        await _handleError("Failed to fetch attendance list");
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      await _handleError(
          "Something went wrong: ${e.toString()}");
    }
  }

  Future<void> _handleError(String message) async {
    if (Get.isDialogOpen == true) {
      DialogHelper.dismissDialog();
    }
    SnackbarHelper.showSnackbar(title: "Failed", message: message);
  }
}
