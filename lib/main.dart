import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;
  String text = "Click to download";

  @override
  void initState() {
    super.initState();
    loadTheme();
  }


  Future<void> loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isDark = prefs.getBool('theme') ?? false;
    });
  }


  Future<void> saveTheme(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('theme', value);
  }


  void loadThemeWithThen() {
    SharedPreferences.getInstance().then((prefs) {
      bool savedTheme = prefs.getBool('theme') ?? false;
      setState(() {
        isDark = savedTheme;
      });
    });
  }


  Future<void> getData() async {
    var response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
    );

    if (response.statusCode == 200) {
      var data = parseJson(response.body);
      setState(() {
        text = data['title'];
      });
    } else {
      setState(() {
        text = "Loading error";
      });
    }
  }


  Map<String, dynamic> parseJson(String body) {
    return jsonDecode(body);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: Text("Homework")),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Dark theme"),
                  Switch(
                    value: isDark,
                    onChanged: (value) {
                      setState(() {
                        isDark = value;
                      });
                      saveTheme(value);
                    },
                  ),
                ],
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: getData,
                child: Text("Load data"),
              ),

              SizedBox(height: 20),

              Text(
                text,
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}