import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:score_hcm/utils/dialog_helper.dart';
import 'package:score_hcm/utils/snackbar_helper.dart';

class LocationService {

  Future<Map<String, dynamic>> checkLocation({
    required bool isFencingApplicable,
    required double officeLat,
    required double officeLong,
    required int fencingRadius,
}) async {
    String message = "";
    bool inFencing = false;

    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      print("---------::: $serviceEnabled");
      if (!serviceEnabled) {
        DialogHelper.dismissDialog();
        message = "Location services are disabled.";
        // inFencing.value = false;
        SnackbarHelper.showSnackbar(title: "Location Error", message: message);
        DialogHelper.dismissDialog();
        Geolocator.openLocationSettings();
        return {
          "inFencing": false,
          "message": message,
        };
      }

      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        DialogHelper.dismissDialog();
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          // inFencing.value = false;
          message = "Location permission denied.";
          SnackbarHelper.showSnackbar(
              title: "Permission Error", message: message);
          return {
            "inFencing": false,
            "message": message,
          };
        }
      }

      if (permission == LocationPermission.deniedForever) {
        DialogHelper.dismissDialog();
        // inFencing.value = false;
        message = "Location permission permanently denied.";
        SnackbarHelper.showSnackbar(
            title: "Permission Error", message: message);
        return {
          "inFencing": false,
          "message": message,
        };
      }

      if (isFencingApplicable) {
        Position currentPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        print(
            "currentPosition:: Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}");
        print("officeLatt:: $officeLat, officeLongg:: $officeLong");
        DialogHelper.dismissDialog();

        double distance = Geolocator.distanceBetween(
          currentPosition.latitude,
          currentPosition.longitude,
          officeLat,
          officeLong,
        );

        print("distance :: $distance");
        print("fencingRadius :: $fencingRadius");

        inFencing = (distance <= fencingRadius) ? true : false;
        message = inFencing
            ? "You are within the geofencing radius."
            : "You are outside the geofencing radius.";
      } else {
        inFencing = true;
        message = "Location recorded (geofencing not required)";
      }
      // SnackbarHelper.showSnackbar(title: "Location Status", message: message);
    } catch (e) {
      DialogHelper.dismissDialog();
      inFencing = false;
      message = "Error: $e";
    }

    return {
      "inFencing": inFencing,
      "message": message,
    };
  }

  Future<Map<String, dynamic>> getLatLongAndIMEI() async {
    double latitude = 0.0;
    double longitude = 0.0;
    String location = "Unknown Location";
    String? deviceId;

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          SnackbarHelper.showSnackbar(
            title: "Permission Denied",
            message: "Location permissions are denied.",
            customDuration: const Duration(seconds: 4),
          );
          return {
            'latitude': latitude,
            'longitude': longitude,
            'imei': deviceId,
            'location': location,
          };
        }
      }

      if (permission == LocationPermission.deniedForever) {
        SnackbarHelper.showSnackbar(
          title: "Permission Permanently Denied",
          message: "Enable location permission from app settings.",
          customDuration: const Duration(seconds: 4),
        );
        return {
          'latitude': latitude,
          'longitude': longitude,
          'imei': deviceId,
          'location': location,
        };
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      latitude = position.latitude;
      longitude = position.longitude;

      // Convert coordinates to address
      List<Placemark> placemarks =
      await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        location =
        "${p.name}, ${p.street}, ${p.locality}, ${p.administrativeArea}, ${p.country}";
      }

      if (Platform.isAndroid) {
        deviceId = await getAndroidId();
        print("Device Id of android : $deviceId");
      } else if (Platform.isIOS) {
        deviceId = await getIosId();
        print("Device Id of ios : $deviceId");
      }
    } catch (e) {
      SnackbarHelper.showSnackbar(
        title: "Location Error",
        message: "Failed to get location or device info: $e",
        customDuration: const Duration(seconds: 4),
      );
    }

    return {
      'latitude': latitude,
      'longitude': longitude,
      'imei': deviceId,
      'location': location,
    };
  }

  Future<String?> getAndroidId() async {
    const platform = MethodChannel('com.scorehcm.sharp/device_id');
    try {
      final String? androidId = await platform.invokeMethod('getAndroidId');
      return androidId;
    } on PlatformException catch (e) {
      print("Failed to get Android ID: '${e.message}'.");
      return null;
    }
  }

  Future<String?> getIosId() async{
    const platform = MethodChannel('com.scorehcm.sharp/device_info');
    try {
      final String deviceId = await platform.invokeMethod('getDeviceId');
      return deviceId;
    } on PlatformException catch (e) {
      print("Failed to get Ios ID: '${e.message}'.");
      return 'unknown_device_id';
    }
  }
}
