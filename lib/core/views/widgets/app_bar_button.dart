import 'dart:ui';
import 'package:flutter/material.dart';

import '../../utils/theme/app_colors.dart';

class AppBarButton extends StatelessWidget {
  final VoidCallback onTap;
  final IconData icon;
  final double size;

  const AppBarButton({
    super.key,
    required this.onTap,
    required this.icon,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.black.withValues(alpha: 0.3),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.white.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Material(
            color: AppColors.transparent,
            child: InkWell(
              onTap: onTap,
              child: Icon(
                icon,
                color: Colors.white,
                size: size * 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
