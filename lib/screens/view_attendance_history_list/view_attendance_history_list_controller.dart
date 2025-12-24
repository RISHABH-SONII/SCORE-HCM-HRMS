import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/view_attendance_history_list_response/view_attendance_history_list_response.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;


class ViewAttendanceHistoryListController extends GetxController{

  final fromDateController = TextEditingController();
  final toDateController = TextEditingController();


  AttendanceHistoryListResponse? attendanceHistoryListResponse;
  final SecureStorage _secureStorage = SecureStorage();
  RxList attendanceHistoryList = [].obs;


  @override
  void onInit() {
    super.onInit();
  }

  void onClose() {
    attendanceHistoryList.clear();
    fromDateController.clear();
    toDateController.clear();
    super.onClose();
  }

  Future<void> fetchAttendanceHistoryList() async{
    final cookie = await _secureStorage.readSecureData("cookie");
    if(cookie == null || cookie.isEmpty){
      _handleError("Authentication cookie not found");
    }

    final fromDate = fromDateController.text.trim();
    final toDate = toDateController.text.trim();

    if (fromDate.isEmpty || toDate.isEmpty) {
      return _handleError("Please select date first");
    }

    DialogHelper.showLoading();

    try{
      final response = await http.get(
        Uri.parse(ApiUrls.attendnaceHistoryAndroid(fromDate, toDate)),
        headers: {
          "Cookie": cookie
        },
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();

      if(response.statusCode != 200){
        _handleError("Failed to fetch attendance history: HTTP ${response.statusCode}");
        return;
      }

      attendanceHistoryListResponse = AttendanceHistoryListResponse.fromJson(json.decode(response.body));
      if(attendanceHistoryListResponse != null && attendanceHistoryListResponse!.success == true){
        attendanceHistoryList.assignAll(attendanceHistoryListResponse?.attendanceList ?? []);
      }

    }on TimeoutException{
      await _handleError("Request timed out");
    }on http.ClientException catch(e){
      await _handleError("Network error: ${e.message}");
    }on FormatException{
      await _handleError("Invalid server response");
    }catch(e){
      _handleError("Something went wrong : ${e.toString()}");
    }
  }

  Future<void> _handleError(String error) async{
    if(Get.isDialogOpen == true){
      DialogHelper.dismissDialog();
    }
    SnackbarHelper.showSnackbar(title: "Failed", message: error);
  }

  Future<void> selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      controller.text = formattedDate;
    }
  }

  String formatDate(String? timestamp) {
    if (timestamp == null) return '-';
    try {
      final date = DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp));
      return DateFormat('dd MMM yyyy').format(date);
    } catch (e) {
      return 'N/A';
    }
  }
}