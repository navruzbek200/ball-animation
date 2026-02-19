import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../buttons_widget.dart'; // yo'lingizga moslang

class CustomExplicit extends StatefulWidget {
  const CustomExplicit({super.key});

  @override
  State<CustomExplicit> createState() => _CustomExplicitState();
}

class _CustomExplicitState extends State<CustomExplicit>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  double bounce(double t) {
    final base = (1 - t) * 250;
    final osc = math.exp(-6 * t) * math.sin(15 * t) * 30;
    return (base + osc).clamp(0.0, 250.0); // double bo'lsin
  }

  void play() => controller.forward(from: 0);
  void reset() => controller.reset();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Explicit")),
      body: Stack(
        children: [
          Center(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) => Transform.translate(
                offset: Offset(0, bounce(controller.value)),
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
