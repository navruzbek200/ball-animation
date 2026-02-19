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
      left: 16,
      right: 16,
      bottom: 16,
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: onPlay,
              child: const Text("Play"),
            ),
          ),
          const SizedBox(width: 12),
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
