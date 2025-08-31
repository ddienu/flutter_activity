import 'package:flutter/material.dart';
import 'package:flutter_activity/card/widgets/custom_card.dart';
import 'package:flutter_activity/drawer/widget/custom_drawer.dart';
import 'package:flutter_activity/homepage/widgets/appbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedLanguage;
  String? imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(),
      drawer: CustomDrawer(
        onLanguageSelected: (language) {
          setState(() {
            selectedLanguage = language;
          });
        },
        languageImagePath: (path) {
          setState(() {
            imagePath = path;
          });
        },
      ),
      body: Center(
        child: selectedLanguage == null
            ? CustomCard(textToShow: "Selecciona un lenguaje del menú")
            : CustomCard(textToShow: "Has seleccionado: ${selectedLanguage!}", imagePath: imagePath),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        child: IconButton(
          onPressed: () {
            setState(() {
              selectedLanguage = null;
            });
          },
          icon: Icon(
            Icons.home, 
            color: Colors.white,
            size: 40.0,
            )
          )
      )
    );
  }
}
