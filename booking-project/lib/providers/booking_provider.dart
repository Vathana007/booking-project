import 'package:flutter/material.dart';
import '../data/models/booking.dart';
import '../data/repositories/booking_repository.dart';

class BookingProvider with ChangeNotifier {
  final BookingRepository bookingRepository;

  List<Booking> _searchResults = [];
  bool isLoading = false;
  String? errorMessage;

  // Filter states
  String? selectedBusType;
  double? minPrice;
  double? maxPrice;
  String sortBy = 'price';

  BookingProvider({required this.bookingRepository});

  List<Booking> get searchResults {
    var results = List<Booking>.from(_searchResults);

    // Apply sorting
    switch (sortBy) {
      case 'price':
        results.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'time':
        results.sort((a, b) => a.departureTime.compareTo(b.departureTime));
        break;
      case 'rating':
        results.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return results;
  }

  Future<void> searchBuses({
    required String from,
    required String to,
    DateTime? date,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      _searchResults = await bookingRepository.searchBuses(
        from: from,
        to: to,
        date: date,
        busType: selectedBusType,
        minPrice: minPrice,
        maxPrice: maxPrice,
      );
    } catch (e) {
      errorMessage = e.toString();
      _searchResults = [];
    }

    isLoading = false;
    notifyListeners();
  }

  void applyFilters({
    String? busType,
    double? min,
    double? max,
  }) {
    selectedBusType = busType;
    minPrice = min;
    maxPrice = max;
    notifyListeners();
  }

  void setSortBy(String sort) {
    sortBy = sort;
    notifyListeners();
  }

  void clearFilters() {
    selectedBusType = null;
    minPrice = null;
    maxPrice = null;
    notifyListeners();
  }
}