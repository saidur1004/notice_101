import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../constants/app_constants.dart';

/// Abstraction for checking real internet connectivity.
///
/// Injectable so unit and widget tests remain 100% deterministic without
/// performing real DNS/network calls.
abstract interface class ConnectivityChecker {
  Future<bool> hasInternetConnection();
}

/// Native connectivity checker backed by `dart:io` DNS lookup with a short
/// timeout. Gracefully returns `true` on web where `dart:io` sockets are
/// unavailable.
class DartIoConnectivityChecker implements ConnectivityChecker {
  const DartIoConnectivityChecker({
    this.hosts = const <String>['dns.google', 'one.one.one.one'],
    this.timeout = AppConstants.connectivityCheckTimeout,
  });

  final List<String> hosts;
  final Duration timeout;

  @override
  Future<bool> hasInternetConnection() async {
    if (kIsWeb) return true;

    for (final host in hosts) {
      try {
        final result = await InternetAddress.lookup(host).timeout(timeout);
        if (result.isNotEmpty && result.first.rawAddress.isNotEmpty) {
          return true;
        }
      } on SocketException {
        continue;
      } on TimeoutException {
        continue;
      } on OSError {
        continue;
      }
    }
    return false;
  }
}
