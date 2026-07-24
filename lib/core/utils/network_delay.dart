import 'dart:math';

/// Simulates network latency so loading states feel realistic.
Future<void> simulateNetworkDelay([Random? random]) {
  final rng = random ?? Random();
  final ms = 300 + rng.nextInt(501);
  return Future<void>.delayed(Duration(milliseconds: ms));
}
