import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status.isGranted;
  }

  static Future<bool> requestAllRequiredPermissions() async {
    final cameraStatus = await requestCameraPermission();
    final locationStatus = await requestLocationPermission();
    return cameraStatus && locationStatus;
  }
}