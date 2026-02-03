import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShopPage(),
    );
  }
}


class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  int cartCount = 0;

  void addToCart() {
    setState(() {
      cartCount++;
    });
  }

  void clearCart() {
    setState(() {
      cartCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
      ),
      body: Column(
        children: [

          Expanded(
            child: Center(
              child: CartInfo(cartCount: cartCount),
            ),
          ),


          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BuyButton(
                  text: 'Buy',
                  color: Colors.green,
                  onPressed: addToCart,
                ),
                BuyButton(
                  text: 'Clear',
                  color: Colors.red,
                  onPressed: clearCart,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class CartInfo extends StatelessWidget {
  final int cartCount;

  const CartInfo({super.key, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Items in cart: $cartCount',
      style: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}


class BuyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;

  const BuyButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
          vertical: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          color: Colors.white,
        ),
      ),
    );
  }
}
