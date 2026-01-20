import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class TripTypeToggle extends StatelessWidget {
  final String title;
  final bool selected;

  const TripTypeToggle({
    super.key,
    required this.title,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primaryBlue
            : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: AppColors.primaryBlue.withOpacity(0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Center(
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            color: selected ? Colors.white : AppColors.textGrey,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          child: Text(title),
        ),
      ),
    );
  }
}
