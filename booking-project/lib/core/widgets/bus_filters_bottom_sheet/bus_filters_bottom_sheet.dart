import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/booking_provider.dart';
import '../../theme/app_colors.dart';
import '../common/bottom_sheet_handle.dart';
import '../common/bottom_sheet_header.dart';
import '../common/bottom_sheet_wrapper.dart';

class BusFiltersBottomSheet extends StatefulWidget {
  final String from;
  final String to;
  final DateTime date;

  const BusFiltersBottomSheet({
    super.key,
    required this.from,
    required this.to,
    required this.date,
  });

  @override
  State<BusFiltersBottomSheet> createState() => _BusFiltersBottomSheetState();
}

class _BusFiltersBottomSheetState extends State<BusFiltersBottomSheet> {
  String? selectedType;
  double minPrice = 0;
  double maxPrice = 50;

  @override
  void initState() {
    super.initState();
    final provider = context.read<BookingProvider>();
    selectedType = provider.selectedBusType;
    minPrice = provider.minPrice ?? 0;
    maxPrice = provider.maxPrice ?? 50;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<BookingProvider>();

    return BottomSheetWrapper(
      isScrollControlled: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BottomSheetHandle(),
          const SizedBox(height: 20),
          BottomSheetHeader(
            title: 'Filters',
            icon: Icons.tune_rounded,
            action: TextButton.icon(
              onPressed: () {
                provider.clearFilters();
                Navigator.pop(context);
                provider.searchBuses(
                  from: widget.from,
                  to: widget.to,
                  date: widget.date,
                );
              },
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Clear'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textGrey,
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildBusTypeFilter(),
          const SizedBox(height: 24),
          _buildPriceRangeFilter(),
          const SizedBox(height: 24),
          _buildApplyButton(provider),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildBusTypeFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bus Type',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: ['All', 'Standard', 'VIP', 'Economy', 'Sleeper']
              .map((type) => _buildBusTypeChip(type))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildBusTypeChip(String type) {
    final isSelected = selectedType == type || (type == 'All' && selectedType == null);
    
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = type == 'All' ? null : type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    AppColors.primaryBlue,
                    AppColors.primaryBlue.withOpacity(0.8),
                  ],
                )
              : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.border,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primaryBlue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Text(
          type,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? Colors.white : AppColors.textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPriceRangeFilter() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Price Range',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
            Text(
              '\$${minPrice.toInt()} - \$${maxPrice.toInt()}',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            rangeTrackShape: RoundedRectRangeSliderTrackShape(),
            activeTrackColor: AppColors.primaryBlue,
            inactiveTrackColor: AppColors.border,
            thumbColor: Colors.white,
            overlayColor: AppColors.primaryBlue.withOpacity(0.2),
            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 12,
              elevation: 4,
            ),
          ),
          child: RangeSlider(
            values: RangeValues(minPrice, maxPrice),
            min: 0,
            max: 50,
            divisions: 10,
            onChanged: (RangeValues values) {
              setState(() {
                minPrice = values.start;
                maxPrice = values.end;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildApplyButton(BookingProvider provider) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          provider.applyFilters(
            busType: selectedType,
            min: minPrice,
            max: maxPrice,
          );
          Navigator.pop(context);
          provider.searchBuses(
            from: widget.from,
            to: widget.to,
            date: widget.date,
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Apply Filters',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}