import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.amber),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Menu"), Text("Autres")],
              ),
            ),
            ListTile(
              onTap: () {
                print("Navgation vers la page d'accueil");
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-accueil",
                  (predicate) => false,
                );
              },
              tileColor: Colors.amber.shade800,
              leading: Icon(Icons.home),
              title: Text("Accueil"),
              trailing: Icon(Icons.chevron_right),
            ),
            Divider(thickness: 5, height: 0),
            ListTile(
              onTap: () {
                print("Navgation vers la page de contact");
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-contact",
                  (predicate) => false,
                );
              },
              tileColor: Colors.amber.shade800,
              leading: Icon(Icons.home),
              title: Text("Contact"),
              trailing: Icon(Icons.chevron_right),
            ),
            Divider(thickness: 5, height: 0),
            ListTile(
              onTap: () {
                print("Navgation vers la page de profil");
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-profil",
                  (predicate) => false,
                );
              },
              tileColor: Colors.amber.shade800,
              leading: Icon(Icons.home),
              title: Text("Profil"),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        actions: [
          Icon(Icons.person),
          IconButton(
            onPressed: () {
              print("vous avez cliqué sur paramètre");
              Navigator.pushNamed(context, "/page-parametre");
            },
            icon: Icon(Icons.settings, color: Colors.white),
          ),
        ],
        backgroundColor: Colors.greenAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text("Accueil"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "premier texte",
              style: TextStyle(
                color: const Color.fromARGB(255, 1, 66, 3),
                fontWeight: FontWeight.bold,
                fontSize: 40,
              ),
            ),
            Text("un autre texte"),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.all(Radius.circular(10)),
                border: Border.all(width: 3, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
