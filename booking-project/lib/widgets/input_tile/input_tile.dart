import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class InputTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;

  const InputTile({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.cardColor,
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textGrey),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: AppColors.textDark),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
