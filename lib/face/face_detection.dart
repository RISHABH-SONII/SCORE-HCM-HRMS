import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:facesdk_plugin/facedetection_interface.dart';
import 'package:score_hcm/face/face_recognition_controller.dart';

class FaceDetectionView extends StatefulWidget implements FaceDetectionInterface {
  final FaceRecognitionController faceRecController;
  final bool isLocationEnabled;
  final bool isFencingApplicable;
  final bool inFencing;

  const FaceDetectionView({
    super.key,
    required this.faceRecController,
    required this.isLocationEnabled,
    required this.isFencingApplicable,
    required this.inFencing,
  });

  @override
  Future<void> onFaceDetected(dynamic faces) async {
    await faceRecController.onFaceDetected(
      faces,
      isLocationenabled: isLocationEnabled,
      isFencingapplicable: isFencingApplicable,
      inFencingradius: inFencing,
    );
  }

  @override
  State<FaceDetectionView> createState() => _FaceDetectionViewState();
}

class _FaceDetectionViewState extends State<FaceDetectionView> {
  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return AndroidView(
        viewType: 'facedetectionview',
        onPlatformViewCreated: _onPlatformViewCreated,
      );
    } else {
      return UiKitView(
        viewType: 'facedetectionview',
        onPlatformViewCreated: _onPlatformViewCreated,
      );
    }
  }

  void _onPlatformViewCreated(int id) {
    widget.faceRecController.initializeFaceDetectionPlatform(id, widget);
  }
}
