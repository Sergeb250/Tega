import '../models/models.dart';

/// Mock data for TegaMoto — used across all phases
class MockData {
  MockData._();

  // ═══════════════════════════════════════════════════════
  // CLIENTS
  // ═══════════════════════════════════════════════════════
  static final List<AppUser> clients = [
    const AppUser(
      id: 'c001',
      name: 'Amina Uwase',
      phone: '+250788123456',
      role: 'client',
      walletBalance: 15000,
      rating: 4.7,
      totalRides: 34,
      verificationStatus: 'approved',
    ),
    const AppUser(
      id: 'c002',
      name: 'Jean Paul Hakizimana',
      phone: '+250722987654',
      role: 'client',
      walletBalance: 8500,
      rating: 4.9,
      totalRides: 12,
      verificationStatus: 'approved',
    ),
  ];

  // ═══════════════════════════════════════════════════════
  // MOTO RIDERS
  // ═══════════════════════════════════════════════════════
  static final List<Driver> motoRiders = [
    const Driver(
      id: 'm001',
      name: 'Eric Nshimiyimana',
      phone: '+250783456789',
      rating: 4.8,
      trips: 312,
      plate: 'RAC 234 B',
      vehicle: 'Honda CB125',
      role: 'moto',
      verified: true,
      online: true,
      lat: -1.9441,
      lng: 30.0619,
      earnings: 45000,
      serviceTypes: ['ride', 'delivery', 'errand'],
      acceptanceRate: 0.94,
      avgResponseTime: 6,
    ),
    const Driver(
      id: 'm002',
      name: 'Patrick Mugisha',
      phone: '+250790123456',
      rating: 4.6,
      trips: 178,
      plate: 'RAD 891 C',
      vehicle: 'Bajaj Boxer',
      role: 'moto',
      verified: true,
      online: true,
      lat: -1.9463,
      lng: 30.0591,
      earnings: 32000,
      serviceTypes: ['ride', 'delivery'],
      acceptanceRate: 0.88,
      avgResponseTime: 10,
    ),
    const Driver(
      id: 'm003',
      name: 'David Habimana',
      phone: '+250785678901',
      rating: 4.9,
      trips: 521,
      plate: 'RAB 445 A',
      vehicle: 'Yamaha YBR',
      role: 'moto',
      verified: true,
      online: true,
      lat: -1.9478,
      lng: 30.0634,
      earnings: 67000,
      serviceTypes: ['ride', 'delivery', 'errand'],
      acceptanceRate: 0.96,
      avgResponseTime: 5,
    ),
  ];

  // ═══════════════════════════════════════════════════════
  // CAB DRIVERS
  // ═══════════════════════════════════════════════════════
  static final List<Driver> cabDrivers = [
    const Driver(
      id: 'cab001',
      name: 'Olivier Niyonzima',
      phone: '+250788234567',
      rating: 4.7,
      trips: 203,
      plate: 'RAE 123 D',
      vehicle: 'Toyota Corolla',
      vehicleColor: 'White',
      role: 'cab',
      verified: true,
      online: true,
      lat: -1.9455,
      lng: 30.0608,
      earnings: 89000,
      serviceTypes: ['ride', 'delivery'],
      acceptanceRate: 0.91,
      avgResponseTime: 12,
    ),
    const Driver(
      id: 'cab002',
      name: 'Sandrine Mukamana',
      phone: '+250722345678',
      rating: 4.9,
      trips: 445,
      plate: 'RAF 567 E',
      vehicle: 'Honda Fit',
      vehicleColor: 'Silver',
      role: 'cab',
      verified: true,
      online: true,
      lat: -1.9432,
      lng: 30.0647,
      earnings: 112000,
      serviceTypes: ['ride', 'delivery', 'errand'],
      acceptanceRate: 0.95,
      avgResponseTime: 7,
    ),
  ];

  /// All drivers combined
  static List<Driver> get allDrivers => [...motoRiders, ...cabDrivers];

  // ═══════════════════════════════════════════════════════
  // ACTIVE JOBS
  // ═══════════════════════════════════════════════════════
  static final List<Job> activeJobs = [
    Job(
      id: 'j001',
      clientId: 'c001',
      driverId: 'm001',
      type: 'ride',
      status: 'in_transit',
      offeredPrice: 800,
      agreedPrice: 800,
      pickup: const LocationPoint(
        name: '1 KG 37 Avenue, Kigali',
        lat: -1.9441,
        lng: 30.0619,
      ),
      destination: const LocationPoint(
        name: 'Kimironko Market, Kigali',
        lat: -1.9355,
        lng: 30.0886,
      ),
      distance: 3.2,
      duration: 12,
      paymentMethod: 'wallet',
      createdAt: DateTime(2025, 1, 15, 11, 30),
    ),
  ];

  // ═══════════════════════════════════════════════════════
  // COMPLETED TRIPS (history)
  // ═══════════════════════════════════════════════════════
  static final List<Job> completedTrips = [
    Job(
      id: 'j010',
      clientId: 'c001',
      driverId: 'm001',
      type: 'ride',
      status: 'completed',
      offeredPrice: 800,
      agreedPrice: 800,
      pickup: const LocationPoint(name: 'Kigali Convention Centre', lat: -1.9530, lng: 30.0926),
      destination: const LocationPoint(name: 'Kimironko Market', lat: -1.9355, lng: 30.0886),
      distance: 3.2,
      duration: 12,
      paymentMethod: 'wallet',
      createdAt: DateTime(2025, 1, 15, 11, 30),
      completedAt: DateTime(2025, 1, 15, 11, 42),
      clientRating: 5.0,
      driverRating: 4.0,
    ),
    Job(
      id: 'j011',
      clientId: 'c001',
      driverId: 'cab001',
      type: 'ride',
      status: 'completed',
      offeredPrice: 2200,
      agreedPrice: 2200,
      pickup: const LocationPoint(name: 'Nyabugogo Bus Station', lat: -1.9395, lng: 30.0450),
      destination: const LocationPoint(name: 'Kigali Airport', lat: -1.9686, lng: 30.1395),
      distance: 8.5,
      duration: 25,
      paymentMethod: 'MTN MoMo',
      createdAt: DateTime(2025, 1, 14, 14, 15),
      completedAt: DateTime(2025, 1, 14, 14, 40),
      clientRating: 4.0,
      driverRating: 5.0,
    ),
    Job(
      id: 'j012',
      clientId: 'c001',
      driverId: 'm003',
      type: 'delivery',
      status: 'completed',
      offeredPrice: 1200,
      agreedPrice: 1000,
      pickup: const LocationPoint(name: 'Simba Supermarket, Remera', lat: -1.9560, lng: 30.1060),
      destination: const LocationPoint(name: 'KG 11 Ave, Kacyiru', lat: -1.9400, lng: 30.0680),
      distance: 4.8,
      duration: 18,
      paymentMethod: 'wallet',
      createdAt: DateTime(2025, 1, 13, 9, 0),
      completedAt: DateTime(2025, 1, 13, 9, 18),
      clientRating: 5.0,
      driverRating: 5.0,
    ),
  ];

  // ═══════════════════════════════════════════════════════
  // TRANSACTIONS
  // ═══════════════════════════════════════════════════════
  static final List<Transaction> transactions = [
    Transaction(
      id: 't001',
      type: 'top_up',
      amount: 10000,
      method: 'MTN MoMo',
      date: DateTime(2025, 1, 15, 9, 23),
      status: 'completed',
    ),
    Transaction(
      id: 't002',
      type: 'trip_payment',
      amount: -800,
      driverName: 'Eric N.',
      date: DateTime(2025, 1, 15, 11, 45),
      status: 'completed',
    ),
    Transaction(
      id: 't003',
      type: 'top_up',
      amount: 5000,
      method: 'Airtel Money',
      date: DateTime(2025, 1, 14, 16, 30),
      status: 'completed',
    ),
    Transaction(
      id: 't004',
      type: 'trip_payment',
      amount: -2200,
      driverName: 'Olivier N.',
      date: DateTime(2025, 1, 14, 14, 40),
      status: 'completed',
    ),
    Transaction(
      id: 't005',
      type: 'top_up',
      amount: 20000,
      method: 'MTN MoMo',
      date: DateTime(2025, 1, 12, 8, 15),
      status: 'completed',
    ),
  ];

  // ═══════════════════════════════════════════════════════
  // RECENT DESTINATIONS
  // ═══════════════════════════════════════════════════════
  static const List<LocationPoint> recentDestinations = [
    LocationPoint(name: 'Kimironko Market', lat: -1.9355, lng: 30.0886),
    LocationPoint(name: 'Kigali Convention Centre', lat: -1.9530, lng: 30.0926),
    LocationPoint(name: 'Nyabugogo Bus Station', lat: -1.9395, lng: 30.0450),
    LocationPoint(name: 'Kigali Airport', lat: -1.9686, lng: 30.1395),
  ];

  // ═══════════════════════════════════════════════════════
  // EARNINGS (for chart - last 7 days)
  // ═══════════════════════════════════════════════════════
  static const List<int> weeklyEarnings = [
    3200, 5600, 4100, 7800, 6400, 8200, 4500,
  ];

  static const List<String> weekDays = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
  ];

  /// Get driver by ID
  static Driver? getDriverById(String id) {
    try {
      return allDrivers.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Get client by ID
  static AppUser? getClientById(String id) {
    try {
      return clients.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Default logged in client
  static AppUser get currentClient => clients[0];

  /// Default logged in rider
  static Driver get currentRider => motoRiders[0];
}
