import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/bus_filters_bottom_sheet/bus_filters_bottom_sheet.dart';
import '../../core/widgets/bus_search_result_card/bus_search_result_card.dart';
import '../../core/widgets/bus_sort_bottom_sheet/bus_sort_bottom_sheet.dart';
import '../../core/widgets/common/icon_container.dart';
import '../../core/widgets/search_state_widgets/search_state_widgets.dart';
import '../../providers/booking_provider.dart';

class BusSearchResultScreen extends StatefulWidget {
  final String from;
  final String to;
  final DateTime? date;

  const BusSearchResultScreen({
    super.key,
    required this.from,
    required this.to,
    this.date,
  });

  @override
  State<BusSearchResultScreen> createState() => _BusSearchResultScreenState();
}

class _BusSearchResultScreenState extends State<BusSearchResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimation();
    _searchBuses();
  }

  void _initializeAnimation() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  void _searchBuses() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingProvider>().searchBuses(
            from: widget.from,
            to: widget.to,
            date: widget.date,
          );
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showFiltersBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BusFiltersBottomSheet(
        from: widget.from,
        to: widget.to,
        date: widget.date ?? DateTime.now(),
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const BusSortBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: Consumer<BookingProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return const LoadingState();
          if (provider.errorMessage != null) {
            return ErrorState(message: provider.errorMessage!);
          }
          if (provider.searchResults.isEmpty) return const EmptyState();

          return _buildResultsList(provider);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: IconContainer(
          icon: Icons.arrow_back_rounded,
          backgroundColor: AppColors.bgColor,
          iconColor: AppColors.textDark,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: _buildAppBarTitle(),
      actions: _buildAppBarActions(),
    );
  }

  Widget _buildAppBarTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${widget.from.split(',').first} → ${widget.to.split(',').first}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          DateFormatter.formatDate(widget.date ?? DateTime.now()),
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textGrey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildAppBarActions() {
    return [
      IconButton(
        icon: IconContainer(
          icon: Icons.tune_rounded,
          backgroundColor: AppColors.bgColor,
          iconColor: AppColors.textDark,
        ),
        onPressed: _showFiltersBottomSheet,
      ),
      IconButton(
        icon: IconContainer(
          icon: Icons.sort_rounded,
          backgroundColor: AppColors.bgColor,
          iconColor: AppColors.textDark,
        ),
        onPressed: _showSortBottomSheet,
      ),
      const SizedBox(width: 8),
    ];
  }

  Widget _buildResultsList(BookingProvider provider) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          const SizedBox(height: 100),
          _buildResultsHeader(provider),
          _buildBusList(provider),
        ],
      ),
    );
  }

  Widget _buildResultsHeader(BookingProvider provider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.directions_bus_rounded,
                  size: 16,
                  color: AppColors.primaryBlue,
                ),
                const SizedBox(width: 6),
                Text(
                  '${provider.searchResults.length} buses',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Text(
            'Sorted by ${DateFormatter.getSortLabel(provider.sortBy)}',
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

  Widget _buildBusList(BookingProvider provider) {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: provider.searchResults.length,
        itemBuilder: (context, index) {
          final booking = provider.searchResults[index];
          return BusSearchResultCard(
            booking: booking,
            onTap: () => _handleBusSelection(booking.company),
          );
        },
      ),
    );
  }

  void _handleBusSelection(String company) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Text('Selected: $company'),
          ],
        ),
        backgroundColor: AppColors.successGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}