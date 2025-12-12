import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NativeDemoPage(),
    );
  }
}

class NativeDemoPage extends StatefulWidget {
  @override
  _NativeDemoPageState createState() => _NativeDemoPageState();
}

class _NativeDemoPageState extends State<NativeDemoPage> {
  static const platform = MethodChannel("native_channel/date");
  String nativeDate = "";
  File? imageFile;

  Future<void> getNativeDate() async {
    try {
      final String result = await platform.invokeMethod("getCurrentDate");
      setState(() => nativeDate = result);
    } catch (e) {
      setState(() => nativeDate = "Error: $e");
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final XFile? photo = await picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      setState(() => imageFile = File(photo.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Native + Camera Demo")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: getNativeDate,
              child: Text("Get Native Date"),
            ),
            SizedBox(height: 10),
            Text(
              nativeDate.isEmpty ? "Date not loaded" : "Native date: $nativeDate",
              style: TextStyle(fontSize: 18),
            ),
            Divider(height: 40),
            ElevatedButton(
              onPressed: pickImage,
              child: Text("Take Photo"),
            ),
            SizedBox(height: 10),
            imageFile == null
                ? Text("No photo yet")
                : Image.file(imageFile!, height: 250),
          ],
        ),
      ),
    );
  }
}
