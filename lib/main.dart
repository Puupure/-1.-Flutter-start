import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class Myself {
  String _name;
  String _surname;

  Myself({required String name, required String surname})
      : _name = name,
        _surname = surname;

  String get fullName => '$_name $_surname';

  set myName(String value) {
    _name = (value);
  }

  set mySurname(String value) {
    _surname = (value);
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final myself = Myself(name: 'Валерія', surname: 'Мазур');

    return MaterialApp(
      home: Scaffold(backgroundColor:Colors.blueGrey,
        body: Center(
          child: Text(
            myself.fullName,
            style: TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
}