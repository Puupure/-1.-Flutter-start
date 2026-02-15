import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ShoppingModel(),
      child: const MyApp(),
    ),
  );
}


class ShoppingModel extends ChangeNotifier {
  final List<String> _items = [
    "Milk",
    "Bread",
    "Eggs",
    "Apples",
    "Bananas",
    "Cheese",
    "Tomatoes"
  ];

  List<String> get items => _items;

  void addItem(String item) {
    if (item.isNotEmpty) {
      _items.add(item);
      notifyListeners();
    }
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE4EC),
      appBar: AppBar(
        title: const Text(
          "Shopping List",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),
      body: const Column(
        children: [
          ItemsCount(),
          Expanded(child: ItemsList()),
          AddItemSection(),
        ],
      ),
    );
  }
}


class ItemsCount extends StatelessWidget {
  const ItemsCount({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShoppingModel>(
      builder: (context, model, child) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Items: ${model.items.length}",
            style: const TextStyle(fontSize: 20),
          ),
        );
      },
    );
  }
}


class ItemsList extends StatelessWidget {
  const ItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShoppingModel>(
      builder: (context, model, child) {
        return ListView.builder(
          itemCount: model.items.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: ListTile(
                title: Text(model.items[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    // Provider.of()
                    Provider.of<ShoppingModel>(context, listen: false)
                        .removeItem(index);
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}


class AddItemSection extends StatefulWidget {
  const AddItemSection({super.key});

  @override
  State<AddItemSection> createState() => _AddItemSectionState();
}

class _AddItemSectionState extends State<AddItemSection> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ShoppingModel>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Add new item",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              foregroundColor: Colors.white,
              minimumSize: const Size(80, 50),
            ),
            onPressed: () {
              model.addItem(controller.text);
              controller.clear();
            },
            child: const Text("Add"),
          )
        ],
      ),
    );
  }
}
