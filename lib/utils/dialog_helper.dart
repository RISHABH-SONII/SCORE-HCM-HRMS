import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DialogHelper {
  static void showLoading({String title = "Loading.."}) {
    Get.dialog(
        Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: EdgeInsets.all(
              15.0,
            ),
            child: Container(
              height: 40,
              child: Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Center(
                    child: CircularProgressIndicator.adaptive(),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(title),
                ],
              ),
            ),
          ),
        ),
        barrierDismissible: false,
    );
  }

  static void showAlreadyMarked({String title = "Attendance Status"}) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Attendance already marked",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              SizedBox(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6540C3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5), // No rounded corners
                    ),
                  ),
                  onPressed: () {
                    Get.back(); // dismiss dialog
                  },
                  child: const Text("OK",style: TextStyle(color: Colors.white),),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }


  static void dismissDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}
