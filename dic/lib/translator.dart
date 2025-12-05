import 'dart:ui';
import 'package:flutter/material.dart';

enum TranslationDirection { enToAr, arToEn }

class TranslatorPage extends StatefulWidget {
  TranslatorPage({super.key});

  @override
  State<TranslatorPage> createState() => _TranslatorPageState();
}

class _TranslatorPageState extends State<TranslatorPage> {
  final TextEditingController input = TextEditingController();
  String result = "";

  TranslationDirection _direction = TranslationDirection.enToAr;


  final Map<String, String> enToAr = {
    "hello": "مرحبا",
    "world": "عالم",
    "good": "جيد",
    "teacher": "معلم",
  };

  final Map<String, String> arToEn = {
    "مرحبا": "hello",
    "عالم": "world",
    "جيد": "good",
    "معلم": "teacher",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("Translator"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "img/bg.jpg",
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  SizedBox(height: 150),
                  glassField("Type text here", input),
                  SizedBox(height: 20),


                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Radio<TranslationDirection>(
                            value: TranslationDirection.enToAr,
                            groupValue: _direction,
                            onChanged: (value) {
                              setState(() {
                                _direction = value!;
                              });
                            },
                          ),
                          Flexible(
                            child: Text(
                              "English → Arabic",
                              style: TextStyle(color: Colors.blue[700]),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Radio<TranslationDirection>(
                            value: TranslationDirection.arToEn,
                            groupValue: _direction,
                            onChanged: (value) {
                              setState(() {
                                _direction = value!;
                              });
                            },
                          ),
                          Flexible(
                            child: Text(
                              "Arabic → English",
                              style: TextStyle(color: Colors.blue[700]),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),


                  ElevatedButton(
                    onPressed: () {
                      List<String> words = input.text.split(" ");
                      List<String> translatedWords = [];

                      for (var word in words) {
                        String key = word.toLowerCase();

                        if (_direction == TranslationDirection.enToAr) {
                          translatedWords.add(
                              enToAr.containsKey(key) ? enToAr[key]! : word);
                        } else {
                          translatedWords.add(
                              arToEn.containsKey(word) ? arToEn[word]! : word);
                        }
                      }

                      result = translatedWords.join(" ");

                      showDialog(
                        context: context,
                        builder: (_) {
                          return AlertDialog(
                            title: Text("Result"),
                            content: Text(result),
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[100],
                      padding:
                      EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    ),
                    child: Text(
                      "Translation",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget glassField(String hint, TextEditingController controller) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.25),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue.withOpacity(0.4)),
              ),
              child: TextField(
                controller: controller,
                style: TextStyle(color: Colors.blue[900]),
                maxLines: 4,
                minLines: 3,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: TextStyle(color: Colors.grey[600]),
                ),
              ),
            ),
        ),
        );
    }
}
