import 'package:daylog/core/providers/supabase_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final test = ref.watch(supabaseClientProvider);
    debugPrint('Dbconnected: ${test.auth.currentSession}');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Daylog'),
      ),
      body: const Center(child: Text('Welcome to Daylog')),
    );
  }
}
