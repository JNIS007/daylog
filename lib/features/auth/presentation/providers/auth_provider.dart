import 'package:daylog/core/providers/supabase_provider.dart';
import 'package:daylog/features/auth/data/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return AuthRepository(client);
}

@Riverpod(keepAlive: true)
Stream<AuthState> authStateChanges(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.authStateChanges;
}

@Riverpod(keepAlive: true)
User? currentUser(Ref ref) {

    ref.watch(authStateChangesProvider);
    final repository = ref.watch(authRepositoryProvider);
    return repository.currentUser;
}
