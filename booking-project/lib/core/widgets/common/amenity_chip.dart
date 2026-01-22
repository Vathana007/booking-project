import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class AmenityChip extends StatelessWidget {
  final String amenity;

  const AmenityChip({
    super.key,
    required this.amenity,
  });

  IconData _getAmenityIcon(String amenity) {
    switch (amenity.toLowerCase()) {
      case 'wifi':
        return Icons.wifi;
      case 'ac':
        return Icons.ac_unit;
      case 'usb charging':
        return Icons.usb;
      case 'reclining seats':
        return Icons.airline_seat_recline_normal;
      default:
        return Icons.check_circle_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.primaryBlue.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getAmenityIcon(amenity),
            size: 12,
            color: AppColors.primaryBlue,
          ),
          const SizedBox(width: 4),
          Text(
            amenity,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}