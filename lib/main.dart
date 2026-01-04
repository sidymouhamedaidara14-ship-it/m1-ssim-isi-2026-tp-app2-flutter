import 'package:app_2/pages/page_accueil.dart';
import 'package:app_2/pages/page_contact.dart';
import 'package:app_2/pages/page_parametre.dart';
import 'package:app_2/pages/page_profil.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "M1 SSIM",
      home: PageAccueil(),
      routes: {
        "/page-accueil": (context) => PageAccueil(),
        "/page-contact": (context) => PageContact(),
        "/page-profil": (context) => PageProfil(),
        "/page-parametre": (context) => PageParametre(),
      },
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),
    );
  }
}
