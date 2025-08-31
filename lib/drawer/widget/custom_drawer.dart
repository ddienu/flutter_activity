import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final Function(String) onLanguageSelected; // callback
  final Function(String)? languageImagePath;

  const CustomDrawer({super.key, required this.onLanguageSelected, this.languageImagePath});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> languages = [
      {"icon": Icons.code, "title": "Java", "imagePath": "Java.png"},
      {"icon": Icons.code, "title": "Python", "imagePath": "Python.png"},
      {
        "icon": Icons.code,
        "title": "C#",
        "imagePath": "CSharp.png",
      }, 
      {
        "icon": Icons.code,
        "title": "C++",
        "imagePath": "Cpp.png",
      }, 
      {"icon": Icons.code, "title": "Golang", "imagePath": "Golang.png"},
      {
        "icon": Icons.code,
        "title": "Javascript",
        "imagePath": "Javascript.png",
      },
      {"icon": Icons.code, "title": "Dart", "imagePath": "Dart.png"},
      {"icon": Icons.code, "title": "Swift", "imagePath": "Swift.png"},
      {"icon": Icons.code, "title": "COBOL", "imagePath": "Cobol.png"},
      {
        "icon": Icons.code,
        "title": "Typescript",
        "imagePath": "Typescript.png",
      },
    ];

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("menu.png"),
                fit: BoxFit.fitHeight,
              ),
            ),
            child: Text(
              "Menú",
              style: TextStyle(color: Colors.blue, fontSize: 20),
            ),
          ),
          ...languages.map(
            (language) => ListTile(
              leading: Icon(language["icon"]),
              title: Text(language["title"]),
              onTap: () {
                Navigator.pop(context); 
                onLanguageSelected(language["title"]); 
                languageImagePath!(language["imagePath"]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
