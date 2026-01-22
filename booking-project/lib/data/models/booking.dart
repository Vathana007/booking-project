class Booking {
  final String id;
  final String company;
  final String from;
  final String to;
  final DateTime date;
  final String departureTime;
  final String arrivalTime;
  final double price;
  final int seatAvailable;
  final String busType;
  final List<String> amenities;
  final double rating;

  Booking({
    required this.id,
    required this.company,
    required this.from,
    required this.to,
    required this.date,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
    required this.seatAvailable,
    required this.busType,
    this.amenities = const [],
    this.rating = 4.0,
  });

  String get duration {
    final dept = _parseTime(departureTime);
    final arr = _parseTime(arrivalTime);
    final diff = arr.difference(dept);
    final hours = diff.inHours;
    final minutes = diff.inMinutes % 60;
    return '${hours}h ${minutes}m';
  }

  DateTime _parseTime(String time) {
    final parts = time.split(':');
    return DateTime(2024, 1, 1, int.parse(parts[0]), int.parse(parts[1]));
  }
}