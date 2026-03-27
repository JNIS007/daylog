import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_provider.g.dart';

@riverpod
String greeting(GreetingRef ref) {
  return 'Welcome to Daylog';
}
