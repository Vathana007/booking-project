import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'icon_container.dart';

class BottomSheetHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget? action;

  const BottomSheetHeader({
    super.key,
    required this.title,
    required this.icon,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconContainer(
              icon: icon,
              backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
              iconColor: AppColors.primaryBlue,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        if (action != null) action!,
      ],
    );
  }
}