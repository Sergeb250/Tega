import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/models.dart';
import '../../data/mock/mock_data.dart';

/// Current user role provider — determines which shell to show
final currentRoleProvider = StateProvider<String?>((ref) => null);

/// Current user provider
final currentUserProvider = StateProvider<AppUser?>((ref) => null);

/// Whether the user is logged in
final isLoggedInProvider = Provider<bool>((ref) {
  return ref.watch(currentUserProvider) != null;
});

/// Phone number entered during login
final loginPhoneProvider = StateProvider<String>((ref) => '');

/// Registration type — 'client', 'moto', or 'cab'
final registrationTypeProvider = StateProvider<String>((ref) => 'client');

/// Registration step for rider/cab (1-4)
final registrationStepProvider = StateProvider<int>((ref) => 1);

/// All available drivers
final allDriversProvider = Provider<List<Driver>>((ref) {
  return MockData.allDrivers;
});

/// Moto riders only
final motoRidersProvider = Provider<List<Driver>>((ref) {
  return MockData.motoRiders;
});

/// Cab drivers only
final cabDriversProvider = Provider<List<Driver>>((ref) {
  return MockData.cabDrivers;
});

/// Online drivers only
final onlineDriversProvider = Provider<List<Driver>>((ref) {
  return MockData.allDrivers.where((d) => d.online).toList();
});

/// Selected service type — 'ride', 'delivery', 'errand'
final selectedServiceTypeProvider = StateProvider<String>((ref) => 'ride');

/// Client wallet balance
final walletBalanceProvider = StateProvider<int>((ref) {
  return MockData.currentClient.walletBalance;
});

/// Transaction history
final transactionsProvider = StateProvider<List<Transaction>>((ref) {
  return MockData.transactions;
});

/// Completed trips
final completedTripsProvider = Provider<List<Job>>((ref) {
  return MockData.completedTrips;
});

/// Favourite drivers
final favouriteDriversProvider = StateProvider<List<Driver>>((ref) {
  return [MockData.motoRiders[0], MockData.cabDrivers[1]];
});

/// Current active job / trip
final activeJobProvider = StateProvider<Job?>((ref) {
  return null;
});

/// Selected driver for booking
final selectedDriverProvider = StateProvider<Driver?>((ref) => null);

/// Pickup location
final pickupLocationProvider = StateProvider<LocationPoint?>((ref) => null);

/// Destination location
final destinationLocationProvider = StateProvider<LocationPoint?>((ref) => null);

/// Offered price
final offeredPriceProvider = StateProvider<int>((ref) => 0);

/// Selected payment method
final selectedPaymentMethodProvider = StateProvider<String>((ref) => 'wallet');

/// Rider online status
final riderOnlineProvider = StateProvider<bool>((ref) => false);

/// Language provider — 'en' or 'rw'
final languageProvider = StateProvider<String>((ref) => 'en');

/// Notification count
final notificationCountProvider = StateProvider<int>((ref) => 2);

/// Bottom nav index for client shell
final clientNavIndexProvider = StateProvider<int>((ref) => 0);

/// Bottom nav index for rider shell
final riderNavIndexProvider = StateProvider<int>((ref) => 0);
