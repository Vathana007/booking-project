import '../models/booking.dart';
import '../services/bus_api_service.dart';

class BookingRepository {
  final BusApiService _busApiService = BusApiService();

  Future<List<Booking>> searchBuses({
    required String from,
    required String to,
    DateTime? date,
    String? busType,
    double? minPrice,
    double? maxPrice,
  }) async {
    try {
      // Call backend API
      final params = {
        'from': from,
        'to': to,
      };
      if (date != null) {
        params['date'] = date.toIso8601String().split('T')[0];
      }

final buses = await _busApiService.searchBuses(params);


      var bookings = buses.map((bus) => bus.toBooking()).toList();

      if (busType != null && busType != 'All') {
        bookings = bookings.where((bus) => bus.busType == busType).toList();
      }

      if (minPrice != null) {
        bookings = bookings.where((bus) => bus.price >= minPrice).toList();
      }

      if (maxPrice != null) {
        bookings = bookings.where((bus) => bus.price <= maxPrice).toList();
      }

      return bookings;
    } catch (e) {
      throw Exception('Failed to search buses: $e');
    }
  }
}