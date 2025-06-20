import 'dart:typed_data';

import 'facesdk_plugin_platform_interface.dart';

class FacesdkPlugin {
  Future<String?> getPlatformVersion() {
    return FacesdkPluginPlatform.instance.getPlatformVersion();
  }

  Future<int?> setActivation(String license) {
    return FacesdkPluginPlatform.instance.setActivation(license);
  }

  Future<int?> init() {
    return FacesdkPluginPlatform.instance.init();
  }

  Future<void> setParam(Map<String, Object> params) async {
    await FacesdkPluginPlatform.instance.setParam(params);
  }

  // Future<dynamic> extractFaces(String imagePath) {
  //   print("image code ::: $imagePath");
  //   final tester = FacesdkPluginPlatform.instance.extractFaces(imagePath);
  //   print("Tester ::: $tester");
  //   return FacesdkPluginPlatform.instance.extractFaces(imagePath);
  // }

  Future<dynamic> extractFaces(String imagePath) async {
    print("Image path: $imagePath");

    try {
      final faces = await FacesdkPluginPlatform.instance.extractFaces(imagePath);
      print("Extracted faces data: ${faces.toString()}");

      // If you want more detailed printing:
      if (faces is List) {
        print("Number of faces detected: ${faces.length}");
        for (var i = 0; i < faces.length; i++) {
          print("Face ${i + 1} data: ${faces[i]}");
        }
      } else {
        print("Faces data structure: $faces");
      }

      return faces;
    } catch (e) {
      print("Error extracting faces: $e");
      rethrow; // Or return null/empty list depending on your needs
    }
  }

  Future<double?> similarityCalculation(
      Uint8List templates1, Uint8List templates2) {
    return FacesdkPluginPlatform.instance
        .similarityCalculation(templates1, templates2);
  }
}
