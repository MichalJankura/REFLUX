import 'package:integration_test/integration_test_driver.dart';

/// Lets `flutter drive --profile` run the tests with compiled code, which
/// `flutter test` cannot do. Needed for meaningful timings.
Future<void> main() => integrationDriver();
