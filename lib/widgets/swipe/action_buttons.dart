import 'package:flutter/material.dart';
import 'pink_circle_button.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onDislike;
  final VoidCallback onLike;
  final VoidCallback? onRewind;
  final bool isRewindEnabled;

  const ActionButtons({
    Key? key,
    required this.onDislike,
    required this.onLike,
    this.onRewind,
    this.isRewindEnabled = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 0),
        child: SizedBox(
          width: 240,
          height: 130,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PinkCircleButton(
                icon: Icons.close_rounded,
                onPressed: onDislike,
                isLarge: true,
                isDisabled: false,
              ),
              PinkCircleButton(
                icon: Icons.replay_rounded,
                onPressed: isRewindEnabled ? onRewind : null,
                isLarge: false,
                isDisabled: !isRewindEnabled,
              ),
              PinkCircleButton(
                icon: Icons.favorite_rounded,
                onPressed: onLike,
                isLarge: true,
                isDisabled: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
} 