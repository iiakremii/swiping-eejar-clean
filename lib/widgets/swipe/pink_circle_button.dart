import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';

class PinkCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLarge;
  final bool isDisabled;

  const PinkCircleButton({
    Key? key,
    required this.icon,
    required this.onPressed,
    this.isLarge = false,
    this.isDisabled = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double size = isLarge ? 54 : 40;
    return Material(
      color: Colors.transparent,
      elevation: 0,
      shape: const CircleBorder(),
      child: InkWell(
        borderRadius: BorderRadius.circular(size / 2),
        onTap: isDisabled ? null : onPressed,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2,
            ),
          ),
          child: Center(
            child: Icon(
              icon,
              size: isLarge ? 32 : 22,
              color: Colors.white,
              weight: 900,
            ),
          ),
        ),
      ),
    );
  }
} 