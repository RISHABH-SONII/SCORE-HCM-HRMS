import 'package:path/path.dart' as p;
import 'dart:io' show Platform;

import 'dart:async';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_exif_rotation/flutter_exif_rotation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:sqflite/sqflite.dart';

import '../screens/home_screen/view/home_view.dart'; //

class MyHomePage extends StatefulWidget {
  final String title;
  var personList = <Person>[];

  MyHomePage({super.key, required this.title});

  @override
  MyHomePageState createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  String _warningState = "";
  bool _visibleWarning = false;

  //final _facesdkPlugin = FacesdkPlugin();

  @override
  void initState() {
    super.initState();
    init();
    enrollPerson();
  }

  Future<void> init() async {
    int facepluginState = -1;
    String warningState = "";
    bool visibleWarning = false;

    try {
      if (Platform.isAndroid) {
       /* await _facesdkPlugin.setActivation(
          "j63rQnZifPT82LEDGFa+wzorKx+M55JQlNr+S0bFfvMULrNYt+UEWIsa11V/Wk1bU9Srti0/FQqp"
              "UczeCxFtiEcABmZGuTzNd27XnwXHUSIMaFOkrpNyNE4MHb7HBm5kU/0J/SAMfybICCWyFajuZ4fL"
              "agozJV5DPKj22oFVaueWMjO/9fMvcps4u1AIiHH2rjP4mEYfiAE8nhHBa1Ou3u/WkXj6jdDafyJo"
              "AFtQHYJYKDU+hcbtCZ3P1f8y1JB5JxOf92ItK4euAt6/OFG9jGfKpo/Fs2mAgwxH3HoWMLJQ16Iy"
              "u2K6boMyDxRQtBJFTiktuJ+ltlay+dVqIi3Jpg==",
        ).then((value) => facepluginState = value ?? -1);*/
      } else {
       /* await _facesdkPlugin.setActivation(
          "nWsdDhTp12Ay5yAm4cHGqx2rfEv0U+Wyq/tDPopH2yz6RqyKmRU+eovPeDcAp3T3IJJYm2LbPSEz"
              "+e+YlQ4hz+1n8BNlh2gHo+UTVll40OEWkZ0VyxkhszsKN+3UIdNXGaQ6QL0lQunTwfamWuDNx7Ss"
              "efK/3IojqJAF0Bv7spdll3sfhE1IO/m7OyDcrbl5hkT9pFhFA/iCGARcCuCLk4A6r3mLkK57be4r"
              "T52DKtyutnu0PDTzPeaOVZRJdF0eifYXNvhE41CLGiAWwfjqOQOHfKdunXMDqF17s+LFLWwkeNAD"
              "PKMT+F/kRCjnTcC8WPX3bgNzyUBGsFw9fcneKA==",
        ).then((value) => facepluginState = value ?? -1);*/
      }

      if (facepluginState == 0) {
       // await _facesdkPlugin.init().then((value) => facepluginState = value ?? -1);
      }
    } catch (e) {
      // Optionally log error e here.
    }

    List<Person> personList = await loadAllPersons();
    //await SettingsPageState.initSettings();

    final prefs = await SharedPreferences.getInstance();
    int? livenessLevel = prefs.getInt("liveness_level");

    try {
      //await _facesdkPlugin.setParam({'check_liveness_level': livenessLevel ?? 0});
    } catch (e) {}

    if (!mounted) return;

    if (facepluginState == -1) {
      warningState = "Invalid license!";
      visibleWarning = true;
    } else if (facepluginState == -2) {
      warningState = "License expired!";
      visibleWarning = true;
    } else if (facepluginState == -3) {
      warningState = "Invalid license!";
      visibleWarning = true;
    } else if (facepluginState == -4) {
      warningState = "No activated!";
      visibleWarning = true;
    } else if (facepluginState == -5) {
      warningState = "Init error!";
      visibleWarning = true;
    }

    setState(() {
      _warningState = warningState;
      _visibleWarning = visibleWarning;
      widget.personList = personList;
    });
  }

  Future<Database> createDB() async {
    // Use the alias 'p' for join.
    final database = openDatabase(
      p.join(await getDatabasesPath(), 'person.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE person(name text, faceJpg blob, templates blob)',
        );
      },
      version: 1,
    );
    return database;
  }

  Future<List<Person>> loadAllPersons() async {
    final db = await createDB();
    final List<Map<String, dynamic>> maps = await db.query('person');
    return List.generate(maps.length, (i) {
      return Person.fromMap(maps[i]);
    });
  }

  Future<void> insertPerson(Person person) async {
    final db = await createDB();
    await db.insert(
      'person',
      person.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    setState(() {
      widget.personList.add(person);
    });
  }

  Future<void> deleteAllPerson() async {
    final db = await createDB();
    await db.delete('person');
    setState(() {
      widget.personList.clear();
    });
    Fluttertoast.showToast(
      msg: "All person deleted!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  Future<void> deletePerson(index) async {
    final db = await createDB();
    await db.delete('person',
        where: 'name=?', whereArgs: [widget.personList[index].name]);
    setState(() {
      widget.personList.removeAt(index);
    });
    Fluttertoast.showToast(
      msg: "Person removed!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  // This helper function shows a dialog to ask for a name.
  Future<String?> _askForName() async {
    String? name;
    TextEditingController controller = TextEditingController();

    await showDialog(
      context: context,
      barrierDismissible: false, // Require user action.
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Enter Person Name'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Enter name here...',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Cancel enrollment.
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                name = controller.text;
                Navigator.of(dialogContext).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
    return name;
  }

  // Modified enrollPerson function that asks for a name before enrolling.
  Future enrollPerson() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.photos, // For images (Android 13+)
      Permission.videos, // For videos (Android 13+)
      Permission.audio,  // For audio files (Android 13+)
    ].request();

    if (statuses[Permission.photos]!.isGranted &&
        statuses[Permission.videos]!.isGranted &&
        statuses[Permission.audio]!.isGranted) {
      print("✅ All media permissions granted!");
    } else {
      print("❌ Permission denied!");
    }
    try {
      // Ask user to choose between Camera or Gallery
      String? source = await showDialog<String>(
        context: context, // Ensure you have a BuildContext
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Select Image Source"),
            content: Text("Choose where to get the image from."),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.pop(context, "Camera"),
                child: Text("Camera"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, "Gallery"),
                child: Text("Gallery"),
              ),
            ],
          );
        },
      );

      if (source == null) return;

      final ImagePicker _picker = ImagePicker();
      final XFile? image = await _picker.pickImage(
        source: source == "Camera" ? ImageSource.camera : ImageSource.gallery,
      );

      if (image == null) return;

      var rotatedImage = await FlutterExifRotation.rotateImage(path: image.path);
     // final faces = await _facesdkPlugin.extractFaces(rotatedImage.path);

      /*if (faces.isEmpty) {
        Fluttertoast.showToast(
          msg: "No face detected!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        return;
      }
*/
      // Ask the user for a name.
      String? name = await _askForName();
      if (name == null || name.trim().isEmpty) {
        Fluttertoast.showToast(
          msg: "Enrollment canceled: No name provided.",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.orange,
          textColor: Colors.white,
        );
        return;
      }

      // Enroll each detected face
    /*  for (var face in faces) {
        Person person = Person(
          name: name.trim(),
          faceJpg: face['faceJpg'],
          templates: face['templates'],
        );
        insertPerson(person);
      }*/

      Fluttertoast.showToast(
        msg: "Person enrolled!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error during enrollment: $e",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return  SizedBox();
    //   Scaffold(
    //   appBar: AppBar(
    //     automaticallyImplyLeading: false,
    //     title: const Text('Face Recognition'),
    //     toolbarHeight: 70,
    //     centerTitle: true,
    //   ),
    //   body: Container(
    //     margin: const EdgeInsets.symmetric(horizontal: 16.0,vertical:80),
    //     child: Column(
    //       children: <Widget>[
    //         const SizedBox(height: 6),
    //         Row(
    //           children: <Widget>[
    //             Expanded(
    //               flex: 1,
    //               child: ElevatedButton.icon(
    //                 label: const Text('Enroll'),
    //                 icon: const Icon(Icons.person_add),
    //                 style: ElevatedButton.styleFrom(
    //                   padding: const EdgeInsets.symmetric(vertical: 10),
    //                   backgroundColor: Theme.of(context).colorScheme.primaryContainer,
    //                   shape: const RoundedRectangleBorder(
    //                     borderRadius: BorderRadius.all(Radius.circular(12.0)),
    //                   ),
    //                 ),
    //                 onPressed: enrollPerson,
    //               ),
    //             ),
    //             const SizedBox(width: 20),
    //             Expanded(
    //               flex: 1,
    //               child: ElevatedButton.icon(
    //                 label: const Text('Identify'),
    //                 icon: const Icon(Icons.person_search),
    //                 style: ElevatedButton.styleFrom(
    //                   padding: const EdgeInsets.symmetric(vertical: 10),
    //                   backgroundColor: Theme.of(context).colorScheme.primaryContainer,
    //                   shape: const RoundedRectangleBorder(
    //                     borderRadius: BorderRadius.all(Radius.circular(12.0)),
    //                   ),
    //                 ),
    //                 onPressed: () {
    //                   Navigator.push(
    //                     context,
    //                     MaterialPageRoute(
    //                       builder: (BuildContext context) => FaceRecognitionView(
    //                         personList: widget.personList,
    //                       ),
    //                     ),
    //                   );
    //                 },
    //               ),
    //             ),
    //           ],
    //         ),
    //         const SizedBox(height: 6),
    //         Expanded(
    //           child: Stack(
    //             children: [
    //               PersonView(
    //                 personList: widget.personList,
    //                 homePageState: this,
    //               ),
    //               Column(
    //                 mainAxisAlignment: MainAxisAlignment.center,
    //                 children: <Widget>[
    //                   Visibility(
    //                     visible: _visibleWarning,
    //                     child: Container(
    //                       width: double.infinity,
    //                       height: 40,
    //                       color: Colors.redAccent,
    //                       child: Center(
    //                         child: Text(
    //                           _warningState,
    //                           textAlign: TextAlign.center,
    //                           style: const TextStyle(fontSize: 20),
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 ],
    //               )
    //             ],
    //           ),
    //         ),
    //         const SizedBox(height: 4),
    //       ],
    //     ),
    //   ),
    // );
  }
}