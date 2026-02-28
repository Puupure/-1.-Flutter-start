import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Міні застосунок',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}



class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String returnedMessage = "Поки немає повідомлень";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Головна")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            buildCard(
              title: "Відкрити звичайну сторінку",
              subtitle: "Простий перехід за ім’ям класу",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SimplePage(),
                  ),
                );
              },
            ),

            buildCard(
              title: "Перейти до профілю",
              subtitle: "Іменована навігація",
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),

            buildCard(
              title: "Надіслати повідомлення",
              subtitle: "Передача та повернення даних",
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        MessagePage(text: "Привіт з головної сторінки 👋"),
                  ),
                );

                setState(() {
                  returnedMessage = result ?? "Повідомлення не отримано";
                });
              },
            ),

            buildCard(
              title: "Відкрити застосунок з вкладками",
              subtitle: "Nested навігація",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TabsPage(),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            Text(
              "Відповідь: $returnedMessage",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}



class SimplePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Звичайна сторінка")),
      body: Center(
        child: Text(
          "Це простий перехід через MaterialPageRoute",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}



class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Профіль")),
      body: Center(
        child: Text(
          "Ви перейшли через Navigator.pushNamed()",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}



class MessagePage extends StatelessWidget {
  final String text;

  MessagePage({required this.text});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Повідомлення")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, "Повідомлення отримано ✅");
              },
              child: Text("Відповісти та повернутися"),
            )
          ],
        ),
      ),
    );
  }
}



class TabsPage extends StatefulWidget {
  @override
  State<TabsPage> createState() => _TabsPageState();
}

class _TabsPageState extends State<TabsPage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    Center(child: Text("Стрічка новин")),
    Center(child: Text("Пошук")),
    Center(child: Text("Налаштування")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Застосунок з вкладками")),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Головна",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Пошук",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Налаштування",
          ),
        ],
      ),
    );
  }
}