import 'package:get/get.dart';
import 'dart:async';

class TimeController extends GetxController {
  // Reactive variable to hold the current time as a String
  RxString currentTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Update time every second
    updateTime();
    Timer.periodic(Duration(seconds: 1), (timer) {
      updateTime();
    });
  }

  void updateTime() {
    // Get current time
    DateTime now = DateTime.now();
    // Format the time (HH:mm:ss)
    currentTime.value = "${now.hour}:${now.minute}:${now.second}";
  }
}
