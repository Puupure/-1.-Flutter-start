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
      home: InstagramTwoPosts(),
    );
  }
}

class InstagramTwoPosts extends StatelessWidget {
  const InstagramTwoPosts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Column(
        children: [

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            child: Row(
              children: const [
                Icon(Icons.arrow_back, color: Colors.white),
                SizedBox(width: 12),
                Text(
                  'Дописи',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [


                      Container(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/avatar.jpg',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),
                                const Text(
                                  '_.mazur_12.31._',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const Icon(Icons.more_vert, color: Colors.white),
                          ],
                        ),
                      ),

                      Image.asset(
                        'assets/photo_1.jpg',
                        height: 300,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      Container(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [

                            Row(
                              children: [
                                Icon(Icons.favorite_border, color: Colors.white),
                                SizedBox(width: 16),
                                Icon(Icons.chat_bubble_outline, color: Colors.white),
                                SizedBox(width: 16),
                                Icon(Icons.send, color: Colors.white),
                              ],
                            ),

                            Icon(Icons.bookmark_border, color: Colors.white),
                          ],
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'Уподобали 61 ',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.fromLTRB(12, 6, 12, 20),
                        child: Text(
                          '3 вересня 2021 р.',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      Container(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/avatar.jpg',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),
                                const Text(
                                  '_.mazur_12.31._',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const Icon(Icons.more_vert, color: Colors.white),
                          ],
                        ),
                      ),

                      Image.asset(
                        'assets/photo_2.jpg',
                        height: 300,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),


                      Container(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [

                            Row(
                              children: [
                                Icon(Icons.favorite_border, color: Colors.white),
                                SizedBox(width: 16),
                                Icon(Icons.chat_bubble_outline, color: Colors.white),
                                SizedBox(width: 16),
                                Icon(Icons.send, color: Colors.white),
                              ],
                            ),

                            Icon(Icons.bookmark_border, color: Colors.white),
                          ],
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'Уподобали 61 ',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.fromLTRB(12, 6, 12, 20),
                        child: Text(
                          '3 вересня 2021 р.',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
