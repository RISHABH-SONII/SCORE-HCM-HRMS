import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:score_hcm/network/response_models/attendance_list_for_approver/attendance_list_for_approver.dart';
import 'package:score_hcm/network/response_models/attendance_outFencing_listResponse/attendance_outFencing_listResponse.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:http/http.dart' as http;
import 'package:score_hcm/utils/snackbar_helper.dart';

class AttendanceListForApproverController extends GetxController {
  final SecureStorage _secureStorage = SecureStorage();

  RxList<AttendanceRequestList> attendanceRequestList =
      <AttendanceRequestList>[].obs;
  RxList<AttendanceOutFencingList> attendanceOutFencingList =
      <AttendanceOutFencingList>[].obs;
  final RxList<int> selectedRequestIds = <int>[].obs;

  AttendanceListForApprover? attendanceListForApprover;
  AttendanceOutFencingListResponse? attendanceOutFencingListResponse;

  TextEditingController multipleReqRejectionReason = TextEditingController();

  bool isSelected(int requestId) => selectedRequestIds.contains(requestId);

  bool get areAllSelected =>
      attendanceRequestList.isNotEmpty &&
      selectedRequestIds.length == attendanceRequestList.length;

  @override
  void onInit() async {
    super.onInit();
    fetchAttendanceList();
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
            attendanceRequestList.map((item) => item.id ?? 0).toList();
  }

  Future<void> approveMultipleAttendanceRequest() async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
    }

    DialogHelper.showLoading();

    try {
      final body = jsonEncode({
        "id": selectedRequestIds.join(','),
      });

      final response = await http
          .post(
            Uri.parse(ApiUrls.approveMultipleAttendanceRequest),
            headers: {
              "Content-Type": "application/json",
              "Cookie": cookie,
            },
            body: body,
          )
          .timeout(const Duration(seconds: 5));

      // Dismiss dialogue before handling response
      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError("Approval Request Failed: HTTP ${response.statusCode}");
        return;
      }
      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No Message from server";
      final status = json["success"]?.toString() == "true";

      if (status) {
        selectedRequestIds.clear(); // optional
        SnackbarHelper.showSnackbar(title: "Success", message: message);
        await fetchAttendanceList(showLoader: false); // optional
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

  Future<void> rejectMultipleAttendanceRequest() async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      _handleError("Authentication cookie not found");
    }

    DialogHelper.showLoading();

    try {
      final body = jsonEncode({
        "id": selectedRequestIds.join(','),
        "reason": multipleReqRejectionReason.text
      });

      final response = await http
          .post(
            Uri.parse(ApiUrls.rejectMultipleAttendanceRequestAndroid),
            headers: {
              "Content-Type": "application/json",
              "Cookie": cookie,
            },
            body: body,
          )
          .timeout(const Duration(seconds: 5));

      // Dismiss dialogue before handling response
      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError("Rejecting Request Failed: HTTP ${response.statusCode}");
        return;
      }
      final json = jsonDecode(response.body);
      final message = json["message"]?.toString() ?? "No Message from server";
      final status = json["success"]?.toString() == "true";

      if (status) {
        selectedRequestIds.clear();
        multipleReqRejectionReason.clear();
        SnackbarHelper.showSnackbar(
            title: "Success", message: message); // optional
        await fetchAttendanceList(showLoader: false); // optional
      } else {
        SnackbarHelper.showSnackbar(
            title: "Rejecting Request Failed", message: message);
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

  Future<void> fetchAttendanceList({bool showLoader = true}) async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      if (showLoader) DialogHelper.dismissDialog();
      _handleError("Authentication cookie not found");
      return;
    }
    // Show loading indicator
    if (showLoader) DialogHelper.showLoading();

    try {
      final response = await http.get(
        Uri.parse(ApiUrls.attendanceListForApprover),
        headers: {
          'Cookie': cookie,
        },
      ).timeout(const Duration(seconds: 5));

      // Dismiss dialogue before handling response
      if (showLoader) DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError(
            "Failed to fetch attendance list: HTTP ${response.statusCode}");
        return;
      }
      final json = jsonDecode(response.body);
      final status = json["success"]?.toString() == "true";

      // Store response data
      await Future.wait([
        _secureStorage.writeSecureData("attendanceList", status.toString()),
      ]);

      if (status) {
        attendanceListForApprover = AttendanceListForApprover.fromJson(json);
        attendanceRequestList.assignAll(
          attendanceListForApprover?.attendanceRequestList ?? [],
        );
      } else {
        _handleError("Failed to fetch attendance list");
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      await _handleError("Error in fetching attendance list: ${e.toString()}");
    }
  }

  Future<void> fetchAttendanceOutFencingList() async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      await _handleError("Authentication cookie not found.");
      return;
    }

    DialogHelper.showLoading();

    try {
      final response = await http.get(
        // TODO apply actual params
        Uri.parse(ApiUrls.attendanceOutFencingHistory("5291", "2024-01-30")),
        headers: {"Cookie": cookie},
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if (response.statusCode != 200) {
        _handleError(
            "Failed to fetch attendance out fencing history: HTTP ${response.statusCode}");
        return;
      }

      final json = jsonDecode(response.body);
      final status = json["success"]?.toString() == "true";

      if (status) {
        attendanceOutFencingListResponse =
            AttendanceOutFencingListResponse.fromJson(json);
        attendanceOutFencingList.assignAll(
            attendanceOutFencingListResponse?.attendanceOutFencingList ?? []);
      } else {
        await _handleError("Failed to fetch out fencing record");
      }
    } on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      await _handleError(
          "Error in fetching geo_fencing record:: ${e.toString()}");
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
