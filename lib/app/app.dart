import 'package:flutter/material.dart';

import 'router.dart';
import '../core/theme/app_theme.dart';

class PowerPayApp extends StatelessWidget {
  const PowerPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'PowerPay',

      theme: AppTheme.lightTheme,

      routerConfig: AppRouter.router,
    );
  }
}