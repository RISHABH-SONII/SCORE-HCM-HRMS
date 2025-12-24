import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:score_hcm/face/face_detection.dart';
import 'package:score_hcm/face/face_recognition_controller.dart';
import 'package:score_hcm/screens/home_screen/model/person.dart';

class FaceRecognitionView extends StatelessWidget {
  final FaceRecognitionController faceRecController =
  Get.put(FaceRecognitionController(), tag: UniqueKey().toString());
  final List<Person> personList;
  final bool inFencing;
  final bool isFencingApplicable;
  final bool isLocationEnabled;

  FaceRecognitionView(
      {super.key,
      required this.personList,
      required this.isLocationEnabled,
      required this.isFencingApplicable,
      required this.inFencing});

  @override
  Widget build(BuildContext context) {
    faceRecController.personList = personList;
    faceRecController.faceRecognitionStart();

    return WillPopScope(
      onWillPop: () async {
        faceRecController.faceDetectionViewController?.stopCamera();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Face Recognition'),
          toolbarHeight: 70,
          centerTitle: true,
        ),
        body: Stack(
          children: <Widget>[
            FaceDetectionView(
              faceRecController: faceRecController,
              isLocationEnabled: isLocationEnabled,
              isFencingApplicable: isFencingApplicable,
              inFencing: inFencing,
            ),
            Positioned.fill(
              child: Obx(() {
                if (faceRecController.faces.isEmpty) {
                  return const SizedBox.shrink();
                }
                return CustomPaint(
                  painter: FacePainter(
                    faces: faceRecController.faces,
                    livenessThreshold: faceRecController.livenessThreshold.value,
                  ),
                );
              }),
            ),
            Obx(
              () {
                if (!faceRecController.recognized.value || faceRecController.isNavigated.value) {
                  return const SizedBox.shrink();
                }
                return _resultUI(context);
              },
            ),
            Obx(() {
              if(!faceRecController.faceMismatchNotified.value || faceRecController.isNavigated.value){
                return const SizedBox.shrink();
              }
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if(!Get.isDialogOpen!){
                  _showMismatchPopup(context);
                }
              },);
              return const SizedBox.shrink();
            },)
          ],
        ),
      ),
    );
  }

  Widget _resultUI(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (faceRecController.enrolledFace != null)
                _imageBlock('Enrolled', faceRecController.enrolledFace),
              if (faceRecController.identifiedFace != null)
                _imageBlock('Identified', faceRecController.identifiedFace),
            ],
          ),
          const SizedBox(height: 10),
          _infoRow('Identified', faceRecController.identifiedName.value),
          _infoRow('Similarity', faceRecController.identifiedSimilarity.value),
          _infoRow(
              'Liveness score', faceRecController.identifiedLiveness.value),
          _infoRow('Yaw', faceRecController.identifiedYaw.value),
          _infoRow('Roll', faceRecController.identifiedRoll.value),
          _infoRow('Pitch', faceRecController.identifiedPitch.value),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        const SizedBox(width: 16),
        Text('$label: $value', style: const TextStyle(fontSize: 18)),
      ],
    );
  }

  Widget _imageBlock(String label, Uint8List image) => Column(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.memory(image, width: 160, height: 160),
      ),
      const SizedBox(height: 5),
      Text(label),
    ],
  );


  void _showMismatchPopup(BuildContext context) {
    // if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.redAccent,
          title: const Text(
            "Face Mismatch!",
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            "No recognized face found. Please try again.",
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: () {
                    Get.back();
                    faceRecController.retryFaceRecognition();
                    // faceDetectionViewController?.startCamera(cameraLens ?? 1);
                  },
                  child: const Text("Try Again",
                      style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () {
                    Get.back();
                    faceRecController.goBackToHome();
                  },
                  child:
                  const Text("Back", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class FacePainter extends CustomPainter {
  final List<dynamic> faces;
  final double livenessThreshold;

  FacePainter({required this.faces, required this.livenessThreshold});

  @override
  void paint(Canvas canvas, Size size) {
    if (faces.isNotEmpty) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0;

      for (final face in faces) {
        try {
          // Ensure face contains all required properties
          if (face['x1'] == null || face['y1'] == null ||
              face['x2'] == null || face['y2'] == null ||
              face['frameWidth'] == null || face['frameHeight'] == null ||
              face['liveness'] == null) {
            continue;
          }

          final xScale = size.width / face['frameWidth'];
          final yScale = size.height / face['frameHeight'];

          // Calculate rectangle coordinates
          final left = face['x1'] * xScale;
          final top = face['y1'] * yScale;
          final right = face['x2'] * xScale;
          final bottom = face['y2'] * yScale;
          final width = right - left;
          final height = bottom - top;

          // Set color based on liveness
          paint.color = face['liveness'] >= livenessThreshold
              ? Colors.green
              : Colors.red;

          // Draw rectangle
          canvas.drawRect(
            Rect.fromLTWH(left, top, width, height),
            paint,
          );

          // Draw text label
          final text = face['liveness'] >= livenessThreshold
              ? "Real ${face['liveness'].toStringAsFixed(2)}"
              : "Spoof ${face['liveness'].toStringAsFixed(2)}";

          final textPainter = TextPainter(
            text: TextSpan(
              text: text,
              style: TextStyle(
                color: paint.color,
                fontSize: 20,
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout();

          textPainter.paint(
            canvas,
            Offset(left, top - 30), // Position text above the rectangle
          );
        } catch (e) {
          debugPrint('Error painting face: $e');
        }
      }
    }
  }

  @override
  bool shouldRepaint(FacePainter oldDelegate) =>
      oldDelegate.faces != faces ||
          oldDelegate.livenessThreshold != livenessThreshold;
}
