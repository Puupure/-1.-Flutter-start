import 'package:flutter/material.dart';

mixin Hello {
  String hello() => "Привіт!";
}

class Person with Hello {
  final String name;
  final String surname;
  final int age;

  Person({
    required this.name,
    required this.surname,
    int age = 22,
  })  : age = age,
        assert(age > 0);

  factory Person.newFriend() {
    return Person(
      name: "Новий",
      surname: "знайомий",
    );
  }

  String get fullName => "$name $surname";
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});



  int Function() projectCounter() {
    int count = 0;
    return () => ++count;
  }

  @override
  Widget build(BuildContext context) {
    final person = Person(name: "Валерія", surname: "Мазур", age: 22);

    String? nickname;
    nickname ??= "Puupure";

    String Function(String) makeUpperCase =
        (text) => text.toUpperCase();

    final String homeworkTitle = "Виконані завдання:";
    final projectCount = projectCounter();

    final List<String> skills = ["HTML", "CSS", "PHP", "Figma"];
    final Set<String> hobbies = {"читати книги", "гуляти", "вишивати"};
    final Map<String, int> pets = {"Собака": 2, "Котик": 1};

    return Scaffold(
      appBar: AppBar(
        title: const Text("Проект 2"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(person.hello(), style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 12),

            Text("Name: ${person.fullName}", style: const TextStyle(fontSize: 20)),
            Text("Age: ${person.age}", style: const TextStyle(fontSize: 20)),
            Text("Nicname: $nickname", style: const TextStyle(fontSize: 20)),

            const Divider(),

            Text(
              makeUpperCase(homeworkTitle),
              style: const TextStyle(fontSize: 20),
            ),


            Text("Проект : ${projectCount()}", style: const TextStyle(fontSize: 20)),
            Text("Проект : ${projectCount()}", style: const TextStyle(fontSize: 20)),

            const Divider(),

            Text("Skills (List): $skills", style: const TextStyle(fontSize: 20)),
            Text("Hobbies (Set): $hobbies", style: const TextStyle(fontSize: 20)),
            Text("Pets (Map): $pets", style: const TextStyle(fontSize: 20)),

            const Divider(),

            Text(
              "Приємно познайомитись:",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(Person.newFriend().fullName, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
