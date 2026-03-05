import 'package:flutter/material.dart';
import '../widgets/animated_bar.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _heightAnimation;
  late Animation<Color?> _colorAnimation;

  bool isAnimating = true;

  @override
  void initState() {
    super.initState();


    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat();


    _heightAnimation = Tween<double>(
      begin: 50,
      end: 250,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );


    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.green,
    ).animate(_controller);
  }

  void toggleAnimation() {
    if (isAnimating) {
      _controller.stop();
    } else {
      _controller.repeat();
    }

    setState(() {
      isAnimating = !isAnimating;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animated Bar Chart"),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [


          Text(
            "My Animated Chart",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 40),


          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AnimatedBar(
                heightAnimation: _heightAnimation,
                colorAnimation: _colorAnimation,
                multiplier: 0.6,
              ),
              AnimatedBar(
                heightAnimation: _heightAnimation,
                colorAnimation: _colorAnimation,
                multiplier: 0.8,
              ),
              AnimatedBar(
                heightAnimation: _heightAnimation,
                colorAnimation: _colorAnimation,
                multiplier: 1.0,
              ),
              AnimatedBar(
                heightAnimation: _heightAnimation,
                colorAnimation: _colorAnimation,
                multiplier: 0.7,
              ),
            ],
          ),
        ],
      ),


      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: toggleAnimation,
          child: Text(
            isAnimating ? "Stop Animation" : "Start Animation",
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}