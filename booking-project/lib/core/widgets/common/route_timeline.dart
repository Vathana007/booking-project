import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class RouteTimeline extends StatelessWidget {
  final String duration;

  const RouteTimeline({
    super.key,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Background line
            Container(
              height: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryBlue.withOpacity(0.3),
                    AppColors.primaryBlue,
                    AppColors.primaryBlue.withOpacity(0.3),
                  ],
                ),
              ),
            ),
            // Start dot
            Positioned(
              left: 0,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                ),
              ),
            ),
            // Bus icon in middle
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.directions_bus,
                size: 14,
                color: AppColors.primaryBlue,
              ),
            ),
            // End arrow
            Positioned(
              right: 0,
              child: Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.primaryBlue,
                size: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            duration,
            style: TextStyle(
              fontSize: 10,
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}