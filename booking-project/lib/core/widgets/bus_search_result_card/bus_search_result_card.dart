import 'package:flutter/material.dart';
import '../../../data/models/booking.dart';
import '../../theme/app_colors.dart';
import '../common/amenity_chip.dart';
import '../common/price_badge.dart';
import '../common/rating_badge.dart';
import '../common/route_timeline.dart';
import '../common/seat_availability_badge.dart';

class BusSearchResultCard extends StatelessWidget {
  final Booking booking;
  final VoidCallback onTap;

  const BusSearchResultCard({
    super.key,
    required this.booking,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: _buildCardDecoration(),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            children: [
              _buildHeader(),
              _buildContent(),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildCardDecoration() {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white,
          Colors.white,
          AppColors.primaryBlue.withOpacity(0.02),
        ],
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: AppColors.border.withOpacity(0.3),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.primaryBlue.withOpacity(0.08),
          blurRadius: 20,
          offset: const Offset(0, 8),
          spreadRadius: 0,
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryBlue.withOpacity(0.1),
            Colors.white.withOpacity(0.1),
          ],
        ),
      ),
      child: Row(
        children: [
          _buildCompanyLogo(),
          const SizedBox(width: 12),
          _buildCompanyInfo(),
          RatingBadge(rating: booking.rating),
        ],
      ),
    );
  }

  Widget _buildCompanyLogo() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.primaryBlue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        Icons.directions_bus_rounded,
        color: AppColors.primaryBlue,
        size: 24,
      ),
    );
  }

  Widget _buildCompanyInfo() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            booking.company,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            booking.busType,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildRouteSection(),
          const SizedBox(height: 16),
          _buildDivider(),
          const SizedBox(height: 16),
          _buildAmenities(),
          const SizedBox(height: 16),
          _buildBottomRow(),
        ],
      ),
    );
  }

  Widget _buildRouteSection() {
    return Row(
      children: [
        _buildLocationTime(
          time: booking.departureTime,
          location: booking.from,
          alignment: CrossAxisAlignment.start,
        ),
        Expanded(
          flex: 2,
          child: RouteTimeline(duration: booking.duration),
        ),
        _buildLocationTime(
          time: booking.arrivalTime,
          location: booking.to,
          alignment: CrossAxisAlignment.end,
          textAlign: TextAlign.right,
        ),
      ],
    );
  }

  Widget _buildLocationTime({
    required String time,
    required String location,
    required CrossAxisAlignment alignment,
    TextAlign? textAlign,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Text(
            time,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            location.length > 15 ? '${location.substring(0, 15)}...' : location,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: textAlign,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppColors.border.withOpacity(0.5),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Widget _buildAmenities() {
    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: booking.amenities
                .take(3)
                .map((amenity) => AmenityChip(amenity: amenity))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SeatAvailabilityBadge(seatsAvailable: booking.seatAvailable),
        PriceBadge(price: booking.price),
      ],
    );
  }
}