import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityProvider = StreamNotifierProvider<ConnectivityNotifier, bool>(() {
  return ConnectivityNotifier();
});

class ConnectivityNotifier extends StreamNotifier<bool> {
  @override
  Stream<bool> build() async* {
    final connectivity = Connectivity();

    // Emit initial status
    final initial = await connectivity.checkConnectivity();
    yield !initial.contains(ConnectivityResult.none);

    // Listen for changes
    await for (final result in connectivity.onConnectivityChanged) {
      yield !result.contains(ConnectivityResult.none);
    }
  }
}
