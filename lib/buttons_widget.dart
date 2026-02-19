import 'package:flutter/material.dart';

class ButtonsBar extends StatelessWidget {
  final VoidCallback onPlay;
  final VoidCallback onReset;

  const ButtonsBar({
    super.key,
    required this.onPlay,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 30,
      left: 20,
      right: 20,
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: onPlay,
              child: const Text("Play"),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton(
              onPressed: onReset,
              child: const Text("Reset"),
            ),
          ),
        ],
      ),
    );
  }
}
