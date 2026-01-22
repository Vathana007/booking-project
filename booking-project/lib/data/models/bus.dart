import '../../data/models/booking.dart';

class Bus {
  final int id;
  final String company;
  final String from;
  final String to;
  final String date;
  final String departureTime;
  final String arrivalTime;
  final double price;
  final int seatAvailable;
  final String busType;
  final double? rating;
  final List<String> amenities;

  Bus({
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
    this.rating,
    required this.amenities,
  });

  factory Bus.fromJson(Map<String, dynamic> json) {
    return Bus(
      id: json['id'],
      company: json['company'],
      from: json['from'],
      to: json['to'],
      date: json['date'],
      departureTime: json['departure_time'],
      arrivalTime: json['arrival_time'],
      price: (json['price'] as num).toDouble(),
      seatAvailable: json['seat_available'],
      busType: json['bus_type'],
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : null,
      amenities: json['amenities'] != null 
          ? List<String>.from(json['amenities']) 
          : [],
    );
  }

  Booking toBooking() {
    return Booking(
      id: id.toString(),
      company: company,
      from: from,
      to: to,
      date: DateTime.parse(date),
      departureTime: departureTime,
      arrivalTime: arrivalTime,
      price: price,
      seatAvailable: seatAvailable,
      busType: busType,
      amenities: amenities,
      rating: rating ?? 0.0,
    );
  }
}