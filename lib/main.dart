import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class SurahPage extends StatelessWidget {
  final String surahName;
  final List<dynamic> surahVerses;
  const SurahPage({
    super.key,
    required this.surahName,
    required this.surahVerses,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A), // Fond sombre 🌚
      appBar: AppBar(
        title: Text(surahName),
        backgroundColor: const Color(0xFF8B5A2B), // Marron comme l'accueil 🪵
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Text.rich(
          TextSpan(
            children: [
              for (var verse in surahVerses) ...[
                TextSpan(
                  text: "${verse['text']} ",
                  style: GoogleFonts.amiri(
                    color: Colors.white,
                    fontSize: 24,
                    height: 2.0, // Espace entre les lignes
                  ),
                ),
                TextSpan(
                  text: "(${verse['id']}) ", // Numéro du verset
                  style: GoogleFonts.amiri(
                    color: const Color(0xFF8B5A2B), // Couleur dorée
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl, // Lecture de droite à gauche ➡️
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> quranData = [];
  Future<void> loadQuranData() async {
    String jsonString = await rootBundle.loadString(
      'assets/quran-full-tashkeel.json',
    );
    final decodeData = jsonDecode(jsonString);
    setState(() {
      quranData = decodeData;
      print(quranData);
    });
  }

  @override
  void initState() {
    super.initState();
    loadQuranData();
  }

  @override
  Widget build(BuildContext context) {
    // C'est ici que tu vas coller ton Scaffold actuel
    return Scaffold(
      backgroundColor: const Color(
        0xFF1A1A1A,
      ), // Un noir/gris très sombre comme sur ton image 🌚
      appBar: AppBar(
        title: const Text('القرآن الكريم'),
        backgroundColor: const Color(
          0xFF8B5A2B,
        ), // Le marron du haut de ton image 🪵
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          final surah = quranData[index];
          final String name = surah["name"];
          String type;

          surah["type"] == "meccan" ? type = "مكية" : type = "مدنية";

          List<dynamic> verses = surah["verses"];

          return ListTile(
            textColor: Colors.white,

            trailing: Text(
              surah["id"].toString(),
              style: TextStyle(fontSize: 19),
            ),
            title: Text(
              name,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: GoogleFonts.amiri(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              "${type} وعدد آياتها ${surah["total_verses"]}",
              textAlign: TextAlign.right,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SurahPage(surahName: name, surahVerses: verses),
                ),
              );
            },
          );
        },
        itemCount: quranData.length,
      ),
    );
  }
}
