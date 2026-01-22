import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class SeatAvailabilityBadge extends StatelessWidget {
  final int seatsAvailable;

  const SeatAvailabilityBadge({
    super.key,
    required this.seatsAvailable,
  });

  @override
  Widget build(BuildContext context) {
    final isLowSeats = seatsAvailable < 10;
    final color = isLowSeats ? Colors.red : AppColors.successGreen;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.event_seat_rounded,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            '$seatsAvailable left',
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}