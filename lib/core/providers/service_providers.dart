import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:furry_care/core/services/auth_services.dart';
import 'package:furry_care/core/services/data_base_services.dart';

final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return DatabaseService();
});

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.read(databaseServiceProvider));
});
