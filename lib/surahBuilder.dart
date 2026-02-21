import 'package:flutter/material.dart';
import 'package:quran/constant.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

final ItemScrollController itemScrollController = ItemScrollController();
final ItemPositionsListener itemPositionsListener =
    ItemPositionsListener.create();

bool fabIconClicked = true;

class SurahBuilder extends StatefulWidget {
  final int sura;
  final List arabic;
  final String suraName;
  final int ayah;

  const SurahBuilder({
    Key? key,
    required this.sura,
    required this.arabic,
    required this.suraName,
    required this.ayah,
  }) : super(key: key);

  @override
  State<SurahBuilder> createState() => _SurahBuilderState();
}

class _SurahBuilderState extends State<SurahBuilder> {
  bool view = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => jumpToAyah());
  }

  void jumpToAyah() {
    if (fabIconClicked) {
      itemScrollController.scrollTo(
        index: widget.ayah,
        duration: const Duration(seconds: 2),
        curve: Curves.easeInOutCubic,
      );
    }
    fabIconClicked = false;
  }

  Future<void> saveBookMark(int surah, int ayah) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("surah", surah);
    await prefs.setInt("ayah", ayah);
  }

  Widget verseBuilder(int index, int previousVerses) {
    return Row(
      children: [
        Expanded(
          child: Text(
            widget.arabic[index + previousVerses]['aya_text'],
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: arabicFontSize,
              fontFamily: arabicFont,
              color: const Color.fromARGB(196, 0, 0, 0),
            ),
          ),
        ),
      ],
    );
  }

  Widget singleSuraBuilder(int lengthOfSura) {
    String fullSura = '';
    int previousVerses = 0;

    if (widget.sura != 0) {
      for (int i = widget.sura - 1; i >= 0; i--) {
        previousVerses += noOfVerses[i];
      }
    }

    if (!view) {
      for (int i = 0; i < lengthOfSura; i++) {
        fullSura += widget.arabic[i + previousVerses]['aya_text'];
      }
    }

    return SafeArea(
      child: view
          ? ScrollablePositionedList.builder(
              itemCount: lengthOfSura,
              itemScrollController: itemScrollController,
              itemPositionsListener: itemPositionsListener,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    (index != 0) || (widget.sura == 0) || (widget.sura == 8)
                        ? const SizedBox()
                        : const ReturnBasmala(),
                    Container(
                      color: index % 2 != 0
                          ? const Color.fromARGB(255, 253, 251, 240)
                          : const Color.fromARGB(255, 253, 247, 230),
                      child: PopupMenuButton(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child:
                              verseBuilder(index, previousVerses),
                        ),
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            child: const Text("Bookmark"),
                            onTap: () {
                              saveBookMark(widget.sura + 1, index);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            )
          : ListView(
              children: [
                if (widget.sura != 0 && widget.sura != 8)
                  const ReturnBasmala(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    fullSura,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: mushafFonstSize,
                      fontFamily: arabicFont,
                      color: const Color.fromARGB(196, 44, 44, 44),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return singleSuraBuilder(noOfVerses[widget.sura]);
  }
}

class ReturnBasmala extends StatelessWidget {
  const ReturnBasmala({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'بسم الله الرحمن الرحيم',
        style: TextStyle(fontFamily: 'me_quran', fontSize: 30),
        textDirection: TextDirection.rtl,
      ),
    );
  }
}

@override
Widget build (BuildContext context) {
int LengthOfSura noofVerses [widget.sura];

return MaterialApp(
theme: ThemeData (primarySwatch: Colors.yellow),
home: Scaffold(
appBar:
AppBar ( I
leading:
Tooltip(
message: Mushaf Mode',
child: TextButton(
child: const Icon(
Icons.chrome_reader_mode,
color: Colors.white,
), // Icon
onPressed: () {
setState(() {
view !view;
});
},
), // TextButton
), // Tooltip
centerTitle:
true,
title: Text(
// widget.
widget.suraName,

title: Text(
// widget.
widget.suraName,
textAlign: TextAlign.center,
style:
const TextStyle(
fontSize: 40,
fontWeight: FontWeight.bold,
color: Colors.white,
fontFamily: 'quran',
shadows: [
Shadow(
offset: Offset(1, 1),
blurRadius: 2.0,
color: Color.fromARGB(255, 0, 0, 0),
), // Shadow
1), // TextStyle
), // Text
backgroundColor: const Color.fromARGB(255, 56, 115, 59),
), // AppBar
body: SingleSuraBuilder (Length0fSura),
A
), // Scaffold
); // MaterialApp
