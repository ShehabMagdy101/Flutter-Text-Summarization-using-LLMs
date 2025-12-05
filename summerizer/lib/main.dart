// import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:open_file/open_file.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Summarizer',
      theme: ThemeData(
          scaffoldBackgroundColor: const Color.fromARGB(255, 37, 36, 54)
          // seedColor: const Color.fromARGB(255, 37, 36, 54)),
          ),
      home: const MyHomePage(title: 'PDF and Text Summarizer'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void openFile(PlatformFile file) {
    OpenFile.open(file.path!);
  }

//void openFiles(List<PlatformFile> files) => Navigator.of(context).push(MaterialPageRoute(builder: (context) => FilesPage(files: files, onOpenedFile: OpenFile));

  // Future<File> saveFilePermanently(PlatformFile file) async {
  //   final appStorage = await getApplicationDocumentsDirectory();
  //   final newFile = File('${appStorage.path}/${file.name}');

  //   return File(file.path!).copy(newFile.path);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20), //for all
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu_rounded),
                    iconSize: 30,
                    color: Colors.white,
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings_suggest),
                    iconSize: 30,
                    color: Colors.white,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 40, bottom: 20),
              child: Text(
                'Hello User, What Would You Like To Summarize?',
                style: GoogleFonts.ibmPlexSans(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const Spacer(), // Adds space between text and the bottom row
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file),
                    iconSize: 30,
                    color: Colors.white,
                    onPressed: () async {
                      final result = await FilePicker.platform.pickFiles(allowMultiple: true);
                      if (result == null) return;

                      //open 1 file
                      final file = result.files.first;
                      openFile(file);

                      // print('Name: ${file.name}');
                      // print('Bytes: ${file.bytes}');
                      // print('Size: ${file.size}');
                      // print('Extension: ${file.extension}');
                      // print('path: ${file.path}');

                      // final newFile = await saveFilePermanently(file);

                      // print('From Path: ${file.path!}');
                      // print('To Path: ${newFile.path}');

                     // openFiles(result.files);
                    },
                  ),
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white, width: 1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white, width: 1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        hintText: 'Input Text or Attach PDFs',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    iconSize: 30,
                    color: Colors.white,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
