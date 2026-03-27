import 'package:flutter/material.dart';
import 'package:daylog/core/router/app_router.dart';
import 'package:daylog/core/theme/app_theme.dart';

class App extends StatelessWidget {
  
  const App({super.key});

  

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Daylog',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: AppRouter.router,
    );
  }
}
