import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'themes/app_theme.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/common/screens/home_screen.dart';
import '../features/auth/providers/auth_provider.dart';

class KMRLIntelliDocsApp extends StatelessWidget {
  const KMRLIntelliDocsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KMRL IntelliDocs',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return authProvider.isAuthenticated
              ? const HomeScreen()
              : const LoginScreen();
        },
      ),
    );
  }
}
