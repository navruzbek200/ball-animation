import 'package:flutter/material.dart';
import '../buttons_widget.dart'; // yo'lingizga moslang

class BuiltInExplicit extends StatefulWidget {
  const BuiltInExplicit({super.key});

  @override
  State<BuiltInExplicit> createState() => _BuiltInExplicitState();
}

class _BuiltInExplicitState extends State<BuiltInExplicit>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    animation = Tween(begin: 250.0, end: 0.0).animate(
      CurvedAnimation(parent: controller, curve: Curves.bounceOut),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void play() {
    controller.status == AnimationStatus.completed
        ? controller.reverse()
        : controller.forward();
  }

  void reset() => controller.reset();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Build-in Explicit")),
      body: Stack(
        children: [
          Center(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) => Transform.translate(
                offset: Offset(0, animation.value),
                child: const Image(
                  image: AssetImage("assets/images/ball.png"),
                  width: 100,
                ),
              ),
            ),
          ),
          ButtonsBar(onPlay: play, onReset: reset),
        ],
      ),
    );
  }
}
