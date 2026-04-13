/// Location point model
class LocationPoint {
  final String name;
  final double lat;
  final double lng;

  const LocationPoint({
    required this.name,
    required this.lat,
    required this.lng,
  });
}

/// User model
class AppUser {
  final String id;
  final String name;
  final String phone;
  final String role; // 'client', 'moto', 'cab'
  final double rating;
  final int totalRides;
  final int walletBalance;
  final String? photoUrl;
  final String verificationStatus;

  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    this.rating = 0.0,
    this.totalRides = 0,
    this.walletBalance = 0,
    this.photoUrl,
    this.verificationStatus = 'pending',
  });

  AppUser copyWith({
    String? id,
    String? name,
    String? phone,
    String? role,
    double? rating,
    int? totalRides,
    int? walletBalance,
    String? photoUrl,
    String? verificationStatus,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      rating: rating ?? this.rating,
      totalRides: totalRides ?? this.totalRides,
      walletBalance: walletBalance ?? this.walletBalance,
      photoUrl: photoUrl ?? this.photoUrl,
      verificationStatus: verificationStatus ?? this.verificationStatus,
    );
  }
}

/// Driver / Rider model (extends user with vehicle info)
class Driver {
  final String id;
  final String name;
  final String phone;
  final double rating;
  final int trips;
  final String plate;
  final String vehicle; // bike model or car model
  final String? vehicleColor;
  final String role; // 'moto' or 'cab'
  final bool verified;
  final bool online;
  final double lat;
  final double lng;
  final int earnings;
  final List<String> serviceTypes;
  final String? photoUrl;
  final double acceptanceRate;
  final int avgResponseTime; // in seconds

  const Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.rating,
    required this.trips,
    required this.plate,
    required this.vehicle,
    this.vehicleColor,
    required this.role,
    this.verified = true,
    this.online = true,
    required this.lat,
    required this.lng,
    this.earnings = 0,
    this.serviceTypes = const ['ride', 'delivery'],
    this.photoUrl,
    this.acceptanceRate = 0.92,
    this.avgResponseTime = 8,
  });
}

/// Job / Trip model
class Job {
  final String id;
  final String clientId;
  final String driverId;
  final String type; // 'ride', 'delivery', 'errand'
  final String status;
  final int offeredPrice;
  final int agreedPrice;
  final LocationPoint pickup;
  final LocationPoint destination;
  final double distance;
  final int duration; // in minutes
  final String paymentMethod;
  final DateTime? createdAt;
  final DateTime? completedAt;
  final double? clientRating;
  final double? driverRating;
  final String? review;

  const Job({
    required this.id,
    required this.clientId,
    required this.driverId,
    required this.type,
    required this.status,
    required this.offeredPrice,
    required this.agreedPrice,
    required this.pickup,
    required this.destination,
    required this.distance,
    required this.duration,
    required this.paymentMethod,
    this.createdAt,
    this.completedAt,
    this.clientRating,
    this.driverRating,
    this.review,
  });

  Job copyWith({
    String? status,
    int? agreedPrice,
    DateTime? completedAt,
    double? clientRating,
    double? driverRating,
    String? review,
  }) {
    return Job(
      id: id,
      clientId: clientId,
      driverId: driverId,
      type: type,
      status: status ?? this.status,
      offeredPrice: offeredPrice,
      agreedPrice: agreedPrice ?? this.agreedPrice,
      pickup: pickup,
      destination: destination,
      distance: distance,
      duration: duration,
      paymentMethod: paymentMethod,
      createdAt: createdAt,
      completedAt: completedAt ?? this.completedAt,
      clientRating: clientRating ?? this.clientRating,
      driverRating: driverRating ?? this.driverRating,
      review: review ?? this.review,
    );
  }
}

/// Transaction model
class Transaction {
  final String id;
  final String type; // 'top_up', 'trip_payment', 'withdrawal'
  final int amount;
  final String? method;
  final String? driverName;
  final DateTime date;
  final String status;

  const Transaction({
    required this.id,
    required this.type,
    required this.amount,
    this.method,
    this.driverName,
    required this.date,
    this.status = 'completed',
  });
}

/// Broadcast response from a driver
class BroadcastResponse {
  final Driver driver;
  final int offeredPrice;
  final bool accepted; // true = accepted client's price, false = counter-offer
  final DateTime receivedAt;

  const BroadcastResponse({
    required this.driver,
    required this.offeredPrice,
    required this.accepted,
    required this.receivedAt,
  });
}
