import 'package:get/get.dart';
import 'package:location/location.dart';

class LocationController extends GetxController {
  final Location location = Location();

  var isServiceEnabled = false.obs;
  var permissionStatus = PermissionStatus.denied.obs;
  var locationData = Rxn<LocationData>();

  // Method to request location permissions and fetch current location
  Future<void> fetchLocation() async {
    try {
      // Check if location service is enabled
      isServiceEnabled.value = await location.serviceEnabled();
      if (!isServiceEnabled.value) {
        isServiceEnabled.value = await location.requestService();
        if (!isServiceEnabled.value) {
          Get.snackbar("Service Disabled", "Please enable location services");
          return;
        }
      }

      // Check and request permission
      permissionStatus.value = await location.hasPermission();
      if (permissionStatus.value == PermissionStatus.denied) {
        permissionStatus.value = await location.requestPermission();
        if (permissionStatus.value != PermissionStatus.granted) {
          Get.snackbar("Permission Denied", "Location permission is required");
          return;
        }
      }

      // Get current location
      locationData.value = await location.getLocation();
    } catch (e) {
      Get.snackbar("Error", "Failed to get location: $e");
    }
  }
}
