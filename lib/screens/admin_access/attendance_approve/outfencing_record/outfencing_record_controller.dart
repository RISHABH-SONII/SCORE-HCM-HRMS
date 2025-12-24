import 'dart:async';
import 'dart:convert';

import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/response_models/attendance_outFencing_listResponse/attendance_outFencing_listResponse.dart';
import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:http/http.dart' as http;
import 'package:score_hcm/utils/snackbar_helper.dart';

class OutFencingRecordController extends GetxController{

  late final String employeeId;
  late final String date;

  var inLocation = ''.obs;
  var outLocation = ''.obs;

  final SecureStorage _secureStorage = SecureStorage();
  RxList<AttendanceOutFencingList> attendanceOutFencingList =
      <AttendanceOutFencingList>[].obs;
  AttendanceOutFencingListResponse? attendanceOutFencingListResponse;

  @override
  void onInit() async{
    super.onInit();
    final args = Get.arguments;
    if (args != null && args is Map) {
      employeeId = args["outFencingEmpId"];
      date = args["outFencingDate"];
        fetchAttendanceOutFencingList(employeeId, date);
    } else {
      print('No arguments passed to this route.');
    }
  }

  Future<void> fetchAttendanceOutFencingList(String employeeId, String date) async {
    final cookie = await _secureStorage.readSecureData("cookie");
    if (cookie == null || cookie.isEmpty) {
      await _handleError("Authentication cookie not found.");
      return;
    }

    if(employeeId == null || employeeId.isEmpty && date == null || date.isEmpty){
      await _handleError("Data not found, Invalid Employee Id or Date");
      return;
    }

    DialogHelper.showLoading();

    try {
      final response = await http.get(
        // TODO apply actual params
        Uri.parse(ApiUrls.attendanceOutFencingHistory(employeeId, date)),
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

        if (attendanceOutFencingList.isNotEmpty) {
          final record = attendanceOutFencingList.first;
          if (record.inTimeCoordinates != null && record.inTimeCoordinates!.contains(',')) {
            final parts = record.inTimeCoordinates!.split(',');
            await _getAddressFromLatLng(parts[0], parts[1], isInLocation: true);
          }
          if (record.outTimeCoordinates != null && record.outTimeCoordinates!.contains(',')) {
            final parts = record.outTimeCoordinates!.split(',');
            await _getAddressFromLatLng(parts[0], parts[1], isInLocation: false);
          }
        }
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

  Future<void> _getAddressFromLatLng(String lat, String lng, {required bool isInLocation}) async {
    try {
      double latitude = double.parse(lat.trim());
      double longitude = double.parse(lng.trim());

      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final Placemark place = placemarks.first;
        String address = "${place.street}, ${place.locality}, ${place.administrativeArea}";
        if (isInLocation) {
          inLocation.value = address;
        } else {
          outLocation.value = address;
        }
      }
    } catch (e) {
      print("Reverse geocoding error: $e");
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