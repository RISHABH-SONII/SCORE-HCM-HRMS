import 'dart:async';
import 'dart:convert';

import 'package:score_hcm/network/retrofit/ApiEndPoints.dart';
import 'package:score_hcm/screens/home_screen/location_service/location_service.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';

class AttendanceService {
  final LocationService _locationService = LocationService();
  final SecureStorage _secureStorage = SecureStorage();

  Future<void> markAttendance({
    required bool isLocationEnabled,
    required bool isFencingApplicable,
    required bool inFencing,
  }) async {
    try {
      final cookie = await _secureStorage.readSecureData("cookie");
      if (cookie == null || cookie.isEmpty) {
        throw Exception("Authentication cookie not found");
      }

      // Show loading indicator
      DialogHelper.showLoading();

      final deviceData = await _locationService.getLatLongAndIMEI().timeout(const Duration(seconds: 10));

      final body = await _prepareRequestBody(
        isLocationEnabled: isLocationEnabled,
        isFencingApplicable: isFencingApplicable,
        inFencing: inFencing,
        deviceData: deviceData,
      );

      final response = await http.post(
        Uri.parse(ApiUrls.markAttendance),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': cookie,
        },
        body: jsonEncode(body),
      ).timeout(const Duration(seconds: 5));

      DialogHelper.dismissDialog();
      // Handle response
      await _handleResponse(response);

    }on TimeoutException {
      await _handleError("Request timed out");
    } on http.ClientException catch (e) {
      await _handleError("Network error: ${e.message}");
    } on FormatException {
      await _handleError("Invalid server response");
    } catch (e) {
      await _handleError("Failed to mark attendance: ${e.toString()}");
    }finally {
      DialogHelper.dismissDialog();
    }
  }

  Future<Map<String, dynamic>> _prepareRequestBody({
    required bool isLocationEnabled,
    required bool isFencingApplicable,
    required bool inFencing,
    required Map<String, dynamic> deviceData,
  }) async {
    final latitude = deviceData['latitude'];
    final longitude = deviceData['longitude'];
    final imei = deviceData['imei'] ?? 'unknown';
    final location = deviceData['location'] ?? 'LiveLocation';

    final body = {
      'imei': imei,
      'location': location,
    };

    if (isLocationEnabled) {
      // Validate coordinates
      if (latitude == null || longitude == null) {
        SnackbarHelper.showSnackbar(title: "Location status", message: "Invalid location coordinates");
      }
      body['Coordinates'] = "$latitude, $longitude";
      body["inFencing"] = isFencingApplicable ? inFencing : true;
    } else {
      body["Coordinates"] = "NoCoordinates";
      body["inFencing"] = true;
    }
    return body;
  }

  Future<void> _handleResponse(http.Response response) async {
    if (response.statusCode != 200) {
      throw Exception("Server returned status code ${response.statusCode}");
    }

    final json = jsonDecode(response.body);
    final message = json["message"]?.toString() ?? "No message from server";
    final status = json["success"]?.toString() ?? "false";

    // Store response data
    await Future.wait([
      _secureStorage.writeSecureData("attendancePunchMessage", message),
      _secureStorage.writeSecureData("attendancePunchStatus", status),
    ]);

    // Show appropriate feedback
    SnackbarHelper.showSnackbar(
      title: "Attendance status",
      message: message,
    );

    if (message == "Attendance marked already.") {
      DialogHelper.showAlreadyMarked();
    }
  }

  Future<void> _handleError(String error) async {
    await _secureStorage.writeSecureData(
      "attendancePunchMessage",
      "Failed to mark attendance",
    );

    SnackbarHelper.showSnackbar(
      title: "Error",
      message: error,
    );
  }
}
