import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../auth/providers/auth_provider.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/custom_app_bar.dart';
import 'search_screen.dart';
import 'documents_screen.dart';
import 'profile_screen.dart';
import '../../station_controller/screens/controller_feed_screen.dart';
import '../../rolling_stock/screens/engineer_feed_screen.dart';
import '../../procurement/screens/finance_dashboard_screen.dart' as finance;
import '../../hr/screens/hr_dashboard_screen.dart';
import '../../safety/screens/safety_dashboard_screen.dart';
import '../../legal/screens/legal_feed_screen.dart';
import '../../executive/screens/executive_dashboard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'KMRL IntelliDocs'),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: const [
          RoleDashboard(),
          SearchScreen(),
          DocumentsScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class RoleDashboard extends StatelessWidget {
  const RoleDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back,',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user?.name ?? 'User',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user?.role ?? 'Role',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Role-based Dashboard Selection
          const Text(
            'Your Dashboard',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          Expanded(
            child: _buildRoleBasedContent(user?.role ?? ''),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleBasedContent(String role) {
    switch (role) {
      case AppConstants.stationController:
        return const ControllerFeedScreen();
      case AppConstants.rollingStockEngineer:
        return const EngineerFeedScreen();
      case AppConstants.procurementOfficer:
        return const finance.FinanceDashboardScreen();
      case AppConstants.hrOfficer:
        return const HRDashboardScreen();
      case AppConstants.safetyOfficer:
        return const SafetyDashboardScreen();
      case AppConstants.legalOfficer:
        return const LegalFeedScreen();
      case AppConstants.executiveDirector:
        return const ExecutiveDashboardScreen();
      default:
        return _buildDefaultDashboard();
    }
  }

  Widget _buildDefaultDashboard() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildDashboardCard(
          'Operations',
          Icons.train,
          AppColors.primary,
          'Monitor real-time operations',
        ),
        _buildDashboardCard(
          'Safety',
          Icons.shield, // safer icon for security
          AppColors.error,
          'Safety alerts and compliance',
        ),
        _buildDashboardCard(
          'Documents',
          Icons.folder,
          AppColors.info,
          'Access all documents',
        ),
        _buildDashboardCard(
          'Reports',
          Icons.analytics,
          AppColors.success,
          'Generate and view reports',
        ),
      ],
    );
  }

  Widget _buildDashboardCard(
      String title, IconData icon, Color color, String subtitle) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
