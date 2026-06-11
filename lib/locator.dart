import 'package:furry_care/core/services/auth_services.dart';
import 'package:furry_care/core/services/data_base_services.dart';
import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;

/// Legacy locator setup. Prefer using Riverpod providers from
/// [service_providers.dart] for dependency injection.
setupLocator() {
  locator.registerSingleton(DatabaseService());
  locator.registerSingleton(AuthService(locator<DatabaseService>()));
}
