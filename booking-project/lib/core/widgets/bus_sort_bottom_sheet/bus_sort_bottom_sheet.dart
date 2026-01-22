import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/booking_provider.dart';
import '../../theme/app_colors.dart';
import '../common/bottom_sheet_handle.dart';
import '../common/bottom_sheet_header.dart';
import '../common/bottom_sheet_wrapper.dart';

class BusSortBottomSheet extends StatelessWidget {
  const BusSortBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<BookingProvider>();

    return BottomSheetWrapper(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BottomSheetHandle(),
          const SizedBox(height: 20),
          const BottomSheetHeader(
            title: 'Sort By',
            icon: Icons.sort_rounded,
          ),
          const SizedBox(height: 20),
          _buildSortOption(
            context,
            'Lowest Price',
            'price',
            provider.sortBy,
            provider,
            Icons.attach_money_rounded,
          ),
          _buildSortOption(
            context,
            'Earliest Departure',
            'time',
            provider.sortBy,
            provider,
            Icons.schedule_rounded,
          ),
          _buildSortOption(
            context,
            'Highest Rating',
            'rating',
            provider.sortBy,
            provider,
            Icons.star_rounded,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildSortOption(
    BuildContext context,
    String title,
    String value,
    String currentSort,
    BookingProvider provider,
    IconData icon,
  ) {
    final isSelected = currentSort == value;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primaryBlue.withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? AppColors.primaryBlue : AppColors.border,
          width: 1.5,
        ),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? AppColors.primaryBlue : AppColors.textGrey,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? AppColors.primaryBlue : AppColors.textDark,
          ),
        ),
        trailing: isSelected
            ? Icon(Icons.check_circle_rounded, color: AppColors.primaryBlue)
            : null,
        onTap: () {
          provider.setSortBy(value);
          Navigator.pop(context);
        },
      ),
    );
  }
}