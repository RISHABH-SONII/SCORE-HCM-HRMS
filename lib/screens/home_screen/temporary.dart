// void onButtonTap() async {
//   // Fetch device info, latitude, and longitude
//   Map<String, dynamic> deviceInfo = await getLatLongAndIMEI();
//   print('Device Info: $deviceInfo');
//
//   // String? imei = deviceInfo['imei'];
//   // double latitude = deviceInfo['latitude'];
//   // double longitude = deviceInfo['longitude'];
//   //
//   // if (imei == null || imei.isEmpty) {
//   //   Get.snackbar('Error', 'Failed to retrieve device IMEI.');
//   //   return;
//   // }
//   //
//   // // Call the API with optional fields
//   // await markAttendanceApiCall(
//   //   imei: imei,
//   //   latitude: latitude == 0.0 ? null : latitude,
//   //   longitude: longitude == 0.0 ? null : longitude,
//   //   inFencing: true, // Set as true or dynamically toggle based on your logic
//   // );
// }

// Future<void> init() async {
//   int facepluginState = -1;
//
//
//   try {
//     if (Platform.isAndroid) {
//             await _facesdkPlugin.setActivation(
//               "j63rQnZifPT82LEDGFa+wzorKx+M55JQlNr+S0bFfvMULrNYt+UEWIsa11V/Wk1bU9Srti0/FQqp"
//                   "UczeCxFtiEcABmZGuTzNd27XnwXHUSIMaFOkrpNyNE4MHb7HBm5kU/0J/SAMfybICCWyFajuZ4fL"
//                   "agozJV5DPKj22oFVaueWMjO/9fMvcps4u1AIiHH2rjP4mEYfiAE8nhHBa1Ou3u/WkXj6jdDafyJo"
//                   "AFtQHYJYKDU+hcbtCZ3P1f8y1JB5JxOf92ItK4euAt6/OFG9jGfKpo/Fs2mAgwxH3HoWMLJQ16Iy"
//                   "u2K6boMyDxRQtBJFTiktuJ+ltlay+dVqIi3Jpg==",
//             ).then((value) => facepluginState = value ?? -1);
//           } else {
//             await _facesdkPlugin.setActivation(
//               "nWsdDhTp12Ay5yAm4cHGqx2rfEv0U+Wyq/tDPopH2yz6RqyKmRU+eovPeDcAp3T3IJJYm2LbPSEz"
//                   "+e+YlQ4hz+1n8BNlh2gHo+UTVll40OEWkZ0VyxkhszsKN+3UIdNXGaQ6QL0lQunTwfamWuDNx7Ss"
//                   "efK/3IojqJAF0Bv7spdll3sfhE1IO/m7OyDcrbl5hkT9pFhFA/iCGARcCuCLk4A6r3mLkK57be4r"
//                   "T52DKtyutnu0PDTzPeaOVZRJdF0eifYXNvhE41CLGiAWwfjqOQOHfKdunXMDqF17s+LFLWwkeNAD"
//                   "PKMT+F/kRCjnTcC8WPX3bgNzyUBGsFw9fcneKA==",
//             ).then((value) => facepluginState = value ?? -1);
//           }
//
//     if (facepluginState == 0) {
//       await _facesdkPlugin.init().then((value) => facepluginState = value ?? -1);
//     }
//
//     // Remove the local variable declaration and assign directly to the class variable
//     personList.value = await loadAllPersons();
//     print("Persons list :: ${personList.value}");
//
//     // await SettingsPageState.initSettings();
//
//     final prefs = await SharedPreferences.getInstance();
//     int? livenessLevel = prefs.getInt("liveness_level");
//
//     try {
//        await _facesdkPlugin.setParam({'check_liveness_level': livenessLevel ?? 0});
//     } catch (e) {}
//
//     if (facepluginState == -1) {
//       warningState.value = "Invalid license!";
//       visibleWarning.value = true;
//     } else if (facepluginState == -2) {
//       warningState.value = "License expired!";
//       visibleWarning.value = true;
//     } else if (facepluginState == -3) {
//       warningState.value = "Invalid license!";
//       visibleWarning.value = true;
//     } else if (facepluginState == -4) {
//       warningState.value = "No activated!";
//       visibleWarning.value = true;
//     } else if (facepluginState == -5) {
//       warningState.value = "Init error!";
//       visibleWarning.value = true;
//     }
//   } catch (e) {
//     print("Error in init: $e");
//   }
// }

// Future<Database> createDB() async {
//   final path = p.join(await getDatabasesPath(), 'person.db');
//   print("Database path: $path");
//
//   return await openDatabase(
//     path,
//     onCreate: (db, version) {
//       print("Creating database table");
//       return db.execute(
//         'CREATE TABLE person(name text, faceJpg blob, templates blob)',
//       );
//     },
//     version: 1,
//   );
// }

// Future<List<Person>> loadAllPersons() async {
//   final db = await createDB();
//   final List<Map<String, dynamic>> maps = await db.query('person');
//   print("Loaded ${maps.length} persons from database");
//   return List.generate(maps.length, (i) {
//     return Person.fromMap(maps[i]);
//   });
// }

// Future<void> insertPerson(Person person) async {
//   print('\n=== BEFORE INSERTION ===');
//   person.printDetails(); // Using our new method
//   final db = await createDB();
//   await db.insert(
//     'person',
//     person.toMap(),
//     conflictAlgorithm: ConflictAlgorithm.replace,
//   );
//     personList.add(person);
//     print('\n=== CURRENT PERSON LIST ===');
//     print('Total persons: ${personList.length}');
//     personList.forEach((p) => print('- ${p.name} (${p.faceJpg.length} bytes)'));
// }

// Future<void> deleteAllPerson() async {
//   final db = await createDB();
//   await db.delete('person');
//   personList.clear();
//   Fluttertoast.showToast(
//     msg: "All person deleted!",
//     toastLength: Toast.LENGTH_SHORT,
//     gravity: ToastGravity.BOTTOM,
//     timeInSecForIosWeb: 1,
//     backgroundColor: Colors.red,
//     textColor: Colors.white,
//     fontSize: 16.0,
//   );
// }
//
// Future<void> deletePerson(index) async {
//   final db = await createDB();
//   await db.delete('person',
//       where: 'name=?', whereArgs: [personList[index].name]);
//   personList.removeAt(index);
//   Fluttertoast.showToast(
//     msg: "Person removed!",
//     toastLength: Toast.LENGTH_SHORT,
//     gravity: ToastGravity.BOTTOM,
//     timeInSecForIosWeb: 1,
//     backgroundColor: Colors.red,
//     textColor: Colors.white,
//     fontSize: 16.0,
//   );
// }

// This helper function shows a dialog to ask for a name.
// Future<String?> _askForName() async {
//   String? name;
//   TextEditingController controller = TextEditingController();
//
//   await showDialog(
//     context: Get.context!,
//     barrierDismissible: false, // Require user action.
//     builder: (BuildContext dialogContext) {
//       return AlertDialog(
//         title: const Text('Enter Person Name'),
//         content: TextField(
//           controller: controller,
//           decoration: const InputDecoration(
//             hintText: 'Enter name here...',
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               // Cancel enrollment.
//               Navigator.of(dialogContext).pop();
//             },
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               name = controller.text;
//               Navigator.of(dialogContext).pop();
//             },
//             child: const Text('OK'),
//           ),
//         ],
//       );
//     },
//   );
//   return name;
// }

// Modified enrollPerson function that asks for a name before enrolling.
// Future enrollPerson() async {
//   try {
//     // Ask user to choose between Camera or Gallery
//     String? source = await showDialog<String>(
//       context: Get.context!,// Ensure you have a BuildContext
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text("Select Image Source"),
//           content: Text("Choose where to get the image from."),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () => Navigator.pop(context, "Camera"),
//               child: Text("Camera"),
//             ),
//             TextButton(
//               onPressed: () => Navigator.pop(context, "Gallery"),
//               child: Text("Gallery"),
//             ),
//           ],
//         );
//       },
//     );
//
//     if (source == null) return;
//
//     final ImagePicker _picker = ImagePicker();
//     final XFile? image = await _picker.pickImage(
//       source: source == "Camera" ? ImageSource.camera : ImageSource.gallery,
//     );
//     DialogHelper.showLoading();
//     if (image == null)
//       {
//         DialogHelper.dismissDialog();
//         return;
//       }
//     var rotatedImage = await FlutterExifRotation.rotateImage(path: image.path);
//    final faces = await _facesdkPlugin.extractFaces(rotatedImage.path);
//    if (faces.isEmpty) {
//       Fluttertoast.showToast(
//         msg: "No face detected!",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     DialogHelper.dismissDialog();
//     // Ask the user for a name.
//     String? name = await _askForName();
//     if (name == null || name.trim().isEmpty) {
//       Fluttertoast.showToast(
//         msg: "Enrollment canceled: No name provided.",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//         backgroundColor: Colors.orange,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     // Enroll each detected face
//     for (var face in faces) {
//       Person person = Person(
//         name: name.trim(),
//         faceJpg: face['faceJpg'],
//         templates: face['templates'],
//       );
//       insertPerson(person);
//     }
//
//     Fluttertoast.showToast(
//       msg: "Person enrolled!",
//       toastLength: Toast.LENGTH_SHORT,
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: Colors.green,
//       textColor: Colors.white,
//     );
//   } catch (e) {
//     Fluttertoast.showToast(
//       msg: "Error during enrollment: $e",
//       toastLength: Toast.LENGTH_SHORT,
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: Colors.red,
//       textColor: Colors.white,
//     );
//   }
// }

// Modified enrollPerson function that asks for a name before enrolling.
// Future enrollPerson() async {
//   try {
//     // Ask user to choose between Camera or Gallery
//     String? source = await showDialog<String>(
//       context: Get.context!,// Ensure you have a BuildContext
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text("Select Image Source"),
//           content: Text("Choose where to get the image from."),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () => Navigator.pop(context, "Camera"),
//               child: Text("Camera"),
//             ),
//             TextButton(
//               onPressed: () => Navigator.pop(context, "Gallery"),
//               child: Text("Gallery"),
//             ),
//           ],
//         );
//       },
//     );
//
//     if (source == null) return;
//
//     final ImagePicker _picker = ImagePicker();
//     final XFile? image = await _picker.pickImage(
//       source: source == "Camera" ? ImageSource.camera : ImageSource.gallery,
//     );
//     DialogHelper.showLoading();
//     if (image == null)
//       {
//         DialogHelper.dismissDialog();
//         return;
//       }
//     var rotatedImage = await FlutterExifRotation.rotateImage(path: image.path);
//    final faces = await _facesdkPlugin.extractFaces(rotatedImage.path);
//    if (faces.isEmpty) {
//       Fluttertoast.showToast(
//         msg: "No face detected!",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     DialogHelper.dismissDialog();
//     // Ask the user for a name.
//     String? name = await _askForName();
//     if (name == null || name.trim().isEmpty) {
//       Fluttertoast.showToast(
//         msg: "Enrollment canceled: No name provided.",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//         backgroundColor: Colors.orange,
//         textColor: Colors.white,
//       );
//       return;
//     }
//
//     // Enroll each detected face
//     for (var face in faces) {
//       Person person = Person(
//         name: name.trim(),
//         faceJpg: face['faceJpg'],
//         templates: face['templates'],
//       );
//       insertPerson(person);
//     }
//
//     Fluttertoast.showToast(
//       msg: "Person enrolled!",
//       toastLength: Toast.LENGTH_SHORT,
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: Colors.green,
//       textColor: Colors.white,
//     );
//   } catch (e) {
//     Fluttertoast.showToast(
//       msg: "Error during enrollment: $e",
//       toastLength: Toast.LENGTH_SHORT,
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: Colors.red,
//       textColor: Colors.white,
//     );
//   }
// }

// Future<void> checkLocation() async {
//   try {
//     // Check if location services are enabled
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     print("---------::: $serviceEnabled");
//     if (!serviceEnabled) {
//       DialogHelper.dismissDialog();
//       message = "Location services are disabled.";
//       inFencing.value = false;
//       SnackbarHelper.showSnackbar(title: "Location Error", message: message);
//       DialogHelper.dismissDialog();
//       Geolocator.openLocationSettings();
//       return;
//     }
//
//     // Check location permission
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       DialogHelper.dismissDialog();
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         inFencing.value = false;
//         message = "Location permission denied.";
//         SnackbarHelper.showSnackbar(
//             title: "Permission Error", message: message);
//         return;
//       }
//     }
//
//     if (permission == LocationPermission.deniedForever) {
//       DialogHelper.dismissDialog();
//       inFencing.value = false;
//       message = "Location permission permanently denied.";
//       SnackbarHelper.showSnackbar(
//           title: "Permission Error", message: message);
//       return;
//     }
//
//     if (isFencingApplicable.value) {
//       Position currentPosition = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       print(
//           "currentPosition:: Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}");
//       print("officeLatt:: $officeLat, officeLongg:: $officeLong");
//       DialogHelper.dismissDialog();
//
//       RxDouble distance = Geolocator.distanceBetween(
//         currentPosition.latitude,
//         currentPosition.longitude,
//         officeLat.value,
//         officeLong.value,
//       ).obs;
//
//       print("distance :: $distance");
//       print("fencingRadius :: $fencingRadius");
//
//       inFencing.value = (distance <= fencingRadius.value) ? true : false;
//       message = inFencing.value
//           ? "You are within the geofencing radius."
//           : "You are outside the geofencing radius.";
//     } else {
//       inFencing.value = true;
//       message = "Location recorded (geofencing not required)";
//     }
//     // SnackbarHelper.showSnackbar(title: "Location Status", message: message);
//   } catch (e) {
//     DialogHelper.dismissDialog();
//     inFencing.value = false;
//     message = "Error: $e";
//   }
// }