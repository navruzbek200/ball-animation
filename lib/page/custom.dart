import 'package:flutter/material.dart';

class CustomImplicit extends StatefulWidget {
  const CustomImplicit({super.key});

  @override
  State<CustomImplicit> createState() => _CustomImplicitState();
}

class _CustomImplicitState extends State<CustomImplicit> {
  bool up = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Implicit")),
      body: Stack(
        children: [
          Center(
            child: BounceImplicit(
              up: up,
              height: 250,
              duration: const Duration(milliseconds: 1000),
              child: const Image(
                image: AssetImage("assets/images/ball.png"),
                width: 100,
              ),
            ),
          ),

          // ✅ buttons (agar sizda boshqa faylda bo‘lmasa)
          _buttons(
                () => setState(() => up = !up),
                () => setState(() => up = false),
          ),
        ],
      ),
    );
  }
}

class BounceImplicit extends ImplicitlyAnimatedWidget {
  final bool up;
  final double height;
  final Widget child;

  const BounceImplicit({
    super.key,
    required this.up,
    required this.height,
    required this.child,
    required super.duration,
    super.curve = Curves.easeOut, // xohlasangiz o'zgartirasiz
  });

  @override
  AnimatedWidgetBaseState<BounceImplicit> createState() => _BounceImplicitState();
}

class _BounceImplicitState extends AnimatedWidgetBaseState<BounceImplicit> {
  Tween<double>? _tween;

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _tween = visitor(
      _tween,
      widget.up ? 1.0 : 0.0,
          (dynamic value) => Tween<double>(begin: value as double),
    ) as Tween<double>?;
  }

  @override
  Widget build(BuildContext context) {
    final double t = _tween?.evaluate(animation) ?? 0.0;
    final double y = (1.0 - t) * widget.height;

    return Transform.translate(
      offset: Offset(0, y),
      child: widget.child,
    );
  }
}

// ✅ Agar _buttons sizda yo‘q bo‘lsa shuni qo‘shib qo‘ying:
Widget _buttons(VoidCallback play, VoidCallback reset) {
  return Positioned(
    left: 16,
    right: 16,
    bottom: 16,
    child: Row(
      children: [
        Expanded(
          child: ElevatedButton(onPressed: play, child: const Text("Play")),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton(onPressed: reset, child: const Text("Reset")),
        ),
      ],
    ),
  );
}
