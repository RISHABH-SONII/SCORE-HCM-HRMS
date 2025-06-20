import 'dart:async';
import 'dart:io';
import 'package:facesdk_plugin/facedetection_interface.dart';
import 'package:facesdk_plugin/facesdk_plugin.dart';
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

import '../screens/home_screen/view/home_view.dart';
import 'face_home.dart'; // Import flutter_tts package


// ignore: must_be_immutable
class FaceRecognitionView extends StatefulWidget {
  final List<Person> personList;
 // FaceDetectionViewController? faceDetectionViewController;
  String _warningState = "";
  bool _visibleWarning = false;

  //final _facesdkPlugin = FacesdkPlugin();
  FaceRecognitionView({super.key, required this.personList}){
    print('Constructor personList:');
    personList.forEach((person) => print('- ${person.name} (${person.faceJpg.length} bytes)'));
  }

  @override
  State<StatefulWidget> createState() => FaceRecognitionViewState();
}

class FaceRecognitionViewState extends State<FaceRecognitionView> {
  dynamic _faces;
  double _livenessThreshold = 0;
  double _identifyThreshold = 0;
  bool _recognized = false;
  String _identifiedName = "";
  String _identifiedSimilarity = "";
  String _identifiedLiveness = "";
  String _identifiedYaw = "";
  String _identifiedRoll = "";
  String _identifiedPitch = "";
  var _identifiedFace;
  var _enrolledFace;
  String _warningState = "";
  bool _visibleWarning = false;

  final _facesdkPlugin = FacesdkPlugin();
  FaceDetectionViewController? faceDetectionViewController;
  var cameraLens;
  // Create an instance of FlutterTts.
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    print('initState personList:');
    widget.personList.forEach((person) {
      print('''
    Name: ${person.name}
    Face JPG size: ${person.faceJpg.length} bytes
    Templates size: ${person.templates.length} bytes
    ''');
    });
    loadSettings();
    faceRecognitionStart();
  }


  Future<void> init() async {
    int facepluginState = -1;
    String warningState = "";
    bool visibleWarning = false;

    try {
      if (Platform.isAndroid) {
      /*  await _facesdkPlugin.setActivation(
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
        await _facesdkPlugin.init().then((value) => facepluginState = value ?? -1);
      }
    } catch (e) {
      // Optionally log error e here.
    }

    List<Person> personList = await loadAllPersons();
   //await SettingsPageState.initSettings();

    final prefs = await SharedPreferences.getInstance();
    int? livenessLevel = prefs.getInt("liveness_level");

    try {
     await _facesdkPlugin.setParam({'check_liveness_level': livenessLevel ?? 0});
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
      personList = personList;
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
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      Fluttertoast.showToast(msg: "Camera permission denied");
      return;
    }
    try {
      // Ask user to choose between Camera or Gallery
      ImageSource? source = await showDialog<ImageSource>(
        context: context, // Ensure you have a BuildContext
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Select Image Source"),
            content: Text("Choose where to get the image from."),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.pop(context, ImageSource.camera),
                child: Text("Camera"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, ImageSource.gallery),
                child: Text("Gallery"),
              ),
            ],
          );
        },
      );

      if (source == null) return;

      final ImagePicker _picker = ImagePicker();
      final XFile? image = await _picker.pickImage(
        source: source,
      );

      print("Image path: ${image!.path}");


      if (image == null) return;




      var rotatedImage = await FlutterExifRotation.rotateImage(path: image.path);
      final faces = await _facesdkPlugin.extractFaces(rotatedImage.path);

      if (faces.isEmpty) {
        Fluttertoast.showToast(
          msg: "No face detected!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        return;
      }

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
     for (var face in faces) {
        Person person = Person(
          name: name.trim(),
          faceJpg: face['faceJpg'],
          templates: face['templates'],
        );
        insertPerson(person);
      }

      Fluttertoast.showToast(
        msg: "Person enrolled!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (BuildContext context) => HomeView(
          ),
        ),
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


  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    String? livenessThreshold = prefs.getString("liveness_threshold");
    String? identifyThreshold = prefs.getString("identify_threshold");
    setState(() {
      _livenessThreshold = double.parse(livenessThreshold ?? "0.7");
      _identifyThreshold = double.parse(identifyThreshold ?? "0.8");
    });
  }

  Future<void> faceRecognitionStart() async {
    // Check camera permission first
    final status = await Permission.camera.status;
    if (!status.isGranted) {
      final result = await Permission.camera.request();
      if (!result.isGranted) {
        Fluttertoast.showToast(msg: "Camera permission denied");
        return;
      }
    }
    if (status.isDenied) {
      final result = await Permission.camera.request();
      if (result.isDenied) {
        Fluttertoast.showToast(msg: "Camera access is required for face recognition");
        Navigator.pop(context); // Go back if permission is denied
        return;
      }
    }

    final prefs = await SharedPreferences.getInstance();
    cameraLens = prefs.getInt("camera_lens");

    setState(() {
      _faces = null;
      _recognized = false;
    });

   await faceDetectionViewController?.startCamera(cameraLens ?? 1);
  }
  bool _faceMismatchNotified = false; // Track if mismatch message was shown

  Future<bool> onFaceDetected(faces) async {
    if (_recognized == true) {
      return false;
    }

    if (!mounted) return false;

    setState(() {
      _faces = faces;
    });

    bool recognized = false;
    double maxSimilarity = -1;
    String maxSimilarityName = "";
    double maxLiveness = -1;
    double maxYaw = -1;
    double maxRoll = -1;
    double maxPitch = -1;
    var enrolledFace, identifiedFace;


    if (faces.isNotEmpty) {
      var face = faces[0];
      for (var person in widget.personList) {
        // Convert List<int> to Uint8List
        Uint8List faceTemplates = Uint8List.fromList(face['templates']);
        Uint8List personTemplates = Uint8List.fromList(person.templates);

        double similarity = await _facesdkPlugin.similarityCalculation(
            faceTemplates, personTemplates) ??
            -1;

        if (maxSimilarity < 1) {
          maxSimilarity = similarity;
          maxSimilarityName = person.name;
          maxLiveness = face['liveness'];
          maxYaw = face['yaw'];
          maxRoll = face['roll'];
          maxPitch = face['pitch'];
          identifiedFace = face['faceJpg'];
          enrolledFace = person.faceJpg;
        }
      }

      if (maxSimilarity > _identifyThreshold && maxLiveness > _livenessThreshold) {
        recognized = true;
      }
    }

    Future.delayed(const Duration(milliseconds: 100), () async {
      if (!mounted) return;
      setState(() {
        _recognized = recognized;
        _identifiedName = maxSimilarityName;
        _identifiedSimilarity = maxSimilarity.toString();
        _identifiedLiveness = maxLiveness.toString();
        _identifiedYaw = maxYaw.toString();
        _identifiedRoll = maxRoll.toString();
        _identifiedPitch = maxPitch.toString();
        _enrolledFace = enrolledFace;
        _identifiedFace = identifiedFace;
      });

      if (recognized) {
        faceDetectionViewController?.stopCamera();
        setState(() {
          _faces = null;
        });

        _faceMismatchNotified = false; // Reset mismatch flag
        await _flutterTts.speak("Welcome $maxSimilarityName");
      } else if (!_faceMismatchNotified) {
        _faceMismatchNotified = true;
        // await Future.delayed(const Duration(seconds: 5)); // 5-second delay

        // Show a red pop-up message
        if (mounted) {
          faceDetectionViewController?.stopCamera();
          _showMismatchPopup();
        }

        await _flutterTts.speak("Face mismatch. No recognized face found. please Enroll ");
      }
    });

    return recognized;
  }

// Show a red pop-up when face mismatch occurs
  void _showMismatchPopup() {
    if (!mounted) return;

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
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                   faceDetectionViewController?.stopCamera();

                    enrollPerson();
                   Navigator.pop(context);

                     Navigator.pop(context);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => MyHomePage(
                          title: 'Face Recognition',
                        ),
                      ),
                    );
                  },
                  child: Container(
                    child: const Text(
                      "Enroll",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    enrollPerson();

                  },
                  child: const Text(
                    "EnrollPerson",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _faceMismatchNotified = false; // Reset flag

                    // Restart camera when "Try Again" is clicked
                   faceDetectionViewController?.startCamera(cameraLens ?? 1);
                  },
                  child: const Text(
                    "Try Again",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    faceDetectionViewController?.stopCamera();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => HomeView(
                        ),
                      ),
                    );

                  },
                  child: const Text(
                    "Back",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        faceDetectionViewController?.stopCamera();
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
           FaceDetectionView(faceRecognitionViewState: this),
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: CustomPaint(
                painter: FacePainter(
                    faces: _faces, livenessThreshold: _livenessThreshold),
              ),
            ),
            Visibility(
              visible: _recognized,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Theme.of(context).colorScheme.background,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: <Widget>[
                        _enrolledFace != null
                            ? Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.memory(
                                _enrolledFace,
                                width: 160,
                                height: 160,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text('Enrolled')
                          ],
                        )
                            : const SizedBox(height: 1),
                        _identifiedFace != null
                            ? Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.memory(
                                _identifiedFace,
                                width: 160,
                                height: 160,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text('Identified')
                          ],
                        )
                            : const SizedBox(height: 1)
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        Text(
                          'Identified: $_identifiedName',
                          style: const TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        Text(
                          'Similarity: $_identifiedSimilarity',
                          style: const TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        Text(
                          'Liveness score: $_identifiedLiveness',
                          style: const TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        Text(
                          'Yaw: $_identifiedYaw',
                          style: const TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        Text(
                          'Roll: $_identifiedRoll',
                          style: const TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        Text(
                          'Pitch: $_identifiedPitch',
                          style: const TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            Theme.of(context).colorScheme.primaryContainer,
                          ),
                          onPressed: () => faceRecognitionStart(),
                          child: const Text('Try again'),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            Theme.of(context).colorScheme.primaryContainer,
                          ),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (BuildContext context) => HomeView(
                                ),
                              ),
                            );

                          },
                          child: const Text('Back'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FaceDetectionView extends StatefulWidget
    implements FaceDetectionInterface {
  FaceRecognitionViewState faceRecognitionViewState;

  FaceDetectionView({super.key, required this.faceRecognitionViewState});

  @override
  Future<void> onFaceDetected(faces) async {
    await faceRecognitionViewState.onFaceDetected(faces);
  }

  @override
  State<StatefulWidget> createState() => _FaceDetectionViewState();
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

  void _onPlatformViewCreated(int id) async {
    final prefs = await SharedPreferences.getInstance();
    var cameraLens = prefs.getInt("camera_lens");

    widget.faceRecognitionViewState.faceDetectionViewController =
        FaceDetectionViewController(id, widget);

    await widget.faceRecognitionViewState.faceDetectionViewController
        ?.initHandler();

    int? livenessLevel = prefs.getInt("liveness_level");
    await widget.faceRecognitionViewState._facesdkPlugin
        .setParam({'check_liveness_level': livenessLevel ?? 0});

    await widget.faceRecognitionViewState.faceDetectionViewController
        ?.startCamera(cameraLens ?? 1);
  }
}


class FacePainter extends CustomPainter {
  dynamic faces;
  double livenessThreshold;
  FacePainter({required this.faces, required this.livenessThreshold});

  @override
  void paint(Canvas canvas, Size size) {
    if (faces != null) {
      var paint = Paint();
      paint.color = const Color.fromARGB(0xff, 0xff, 0, 0);
      paint.style = PaintingStyle.stroke;
      paint.strokeWidth = 3;

      for (var face in faces) {
        double xScale = face['frameWidth'] / size.width;
        double yScale = face['frameHeight'] / size.height;

        String title = "";
        Color color = const Color.fromARGB(0xff, 0xff, 0, 0);
        if (face['liveness'] < livenessThreshold) {
          color = const Color.fromARGB(0xff, 0xff, 0, 0);
          title = "Spoof " + face['liveness'].toString();
        } else {
          color = const Color.fromARGB(0xff, 0, 0xff, 0);
          title = "Real " + face['liveness'].toString();
        }

        TextSpan span = TextSpan(
            style: TextStyle(color: color, fontSize: 20), text: title);
        TextPainter tp = TextPainter(
            text: span,
            textAlign: TextAlign.left,
            textDirection: TextDirection.ltr);
        tp.layout();
        tp.paint(
            canvas, Offset(face['x1'] / xScale, face['y1'] / yScale - 30));

        paint.color = color;
        canvas.drawRect(
          Offset(face['x1'] / xScale, face['y1'] / yScale) &
          Size((face['x2'] - face['x1']) / xScale,
              (face['y2'] - face['y1']) / yScale),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
