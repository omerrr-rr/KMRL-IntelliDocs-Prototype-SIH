import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/alert_model.dart';
import '../../../core/services/mock_data_service.dart';

class SafetyDashboardScreen extends StatefulWidget {
  const SafetyDashboardScreen({super.key});

  @override
  State<SafetyDashboardScreen> createState() => _SafetyDashboardScreenState();
}

class _SafetyDashboardScreenState extends State<SafetyDashboardScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  List<AlertModel> safetyAlerts = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadSafetyData();
  }

  void _loadSafetyData() {
    setState(() {
      safetyAlerts = MockDataService.getAlertsForRole('Safety Officer');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Safety Metrics Dashboard
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Main Safety Score
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.success,
                      AppColors.success.withOpacity(0.7)
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Safety Score',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '92%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Excellent Safety Rating',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Safety Stats Row
              Row(
                children: [
                  Expanded(
                    child: _buildStatsCard(
                        'Active Drills', '3', AppColors.info, Icons.emergency),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatsCard('Incidents', '0', AppColors.success,
                        Icons.check_circle),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatsCard(
                        'Pending', '5', AppColors.warning, Icons.pending),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Tab Bar
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(6),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: const [
              Tab(text: 'Deadlines'),
              Tab(text: 'Alerts'),
              Tab(text: 'Audits'),
            ],
          ),
        ),

        // Tab Content
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildDeadlinesTab(),
              _buildAlertsTab(),
              _buildAuditsTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCard(
      String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDeadlinesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildDeadlineCard(
          'Fire Safety Inspection',
          'Annual fire safety equipment inspection due',
          DateTime.now().add(const Duration(days: 7)),
          'high',
          'SAF-INS-2024-Q4',
        ),
        _buildDeadlineCard(
          'Emergency Drill - Platform 1',
          'Monthly emergency evacuation drill',
          DateTime.now().add(const Duration(days: 3)),
          'medium',
          'EMG-DRL-P1-DEC',
        ),
        _buildDeadlineCard(
          'Safety Training Completion',
          'New employee safety orientation completion',
          DateTime.now().add(const Duration(days: 14)),
          'low',
          'TRN-SAF-2024-12',
        ),
        _buildDeadlineCard(
          'Hazard Assessment Review',
          'Quarterly hazard assessment and mitigation review',
          DateTime.now().add(const Duration(days: 21)),
          'medium',
          'HAZ-ASS-Q4-2024',
        ),
      ],
    );
  }

  Widget _buildAlertsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: safetyAlerts.length + 2, // Add mock alerts
      itemBuilder: (context, index) {
        if (index < safetyAlerts.length) {
          return _buildAlertCard(safetyAlerts[index]);
        } else {
          // Add mock safety alerts
          final mockAlerts = [
            AlertModel(
              id: 'safety_1',
              title: 'Platform Overcrowding Detected',
              description:
                  'Platform 2 showing high passenger density during peak hours',
              severity: 'medium',
              timestamp: DateTime.now().subtract(const Duration(hours: 1)),
              acknowledged: false,
              sourceDocument: 'Crowd Monitoring System',
              category: 'Operations',
            ),
            AlertModel(
              id: 'safety_2',
              title: 'Equipment Maintenance Alert',
              description:
                  'Fire suppression system requires scheduled maintenance',
              severity: 'high',
              timestamp: DateTime.now().subtract(const Duration(hours: 4)),
              acknowledged: false,
              sourceDocument: 'Maintenance Schedule MS-2024',
              category: 'Equipment',
            ),
          ];
          return _buildAlertCard(mockAlerts[index - safetyAlerts.length]);
        }
      },
    );
  }

  Widget _buildAuditsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildAuditCard(
          'Monthly Safety Audit',
          'Comprehensive safety systems and procedures audit',
          'completed',
          DateTime.now().subtract(const Duration(days: 15)),
          'AUD-SAF-2024-11',
        ),
        _buildAuditCard(
          'Fire Safety Systems Audit',
          'Fire detection and suppression systems evaluation',
          'in_progress',
          DateTime.now().subtract(const Duration(days: 5)),
          'AUD-FIRE-2024-12',
        ),
        _buildAuditCard(
          'Emergency Response Audit',
          'Emergency procedures and response time evaluation',
          'scheduled',
          DateTime.now().add(const Duration(days: 10)),
          'AUD-EMG-2025-01',
        ),
      ],
    );
  }

  Widget _buildDeadlineCard(String title, String description, DateTime dueDate,
      String priority, String refNumber) {
    final color = _getPriorityColor(priority);
    final daysUntilDue = dueDate.difference(DateTime.now()).inDays;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    priority.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.schedule, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  'Due in $daysUntilDue days',
                  style: TextStyle(
                    fontSize: 12,
                    color: daysUntilDue <= 7
                        ? AppColors.error
                        : Colors.grey.shade600,
                    fontWeight:
                        daysUntilDue <= 7 ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.label, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  refNumber,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('View Details'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Mark Complete'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertCard(AlertModel alert) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _getSeverityColor(alert.severity).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.warning,
            color: _getSeverityColor(alert.severity),
          ),
        ),
        title: Text(
          alert.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(alert.description),
            const SizedBox(height: 4),
            Text(
              '${alert.sourceDocument} • ${_formatTime(alert.timestamp)}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
        trailing: alert.acknowledged
            ? const Icon(Icons.check_circle, color: AppColors.success)
            : IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
      ),
    );
  }

  Widget _buildAuditCard(String title, String description, String status,
      DateTime date, String refNumber) {
    final color = _getStatusColor(status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.fact_check, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    status.toUpperCase().replaceAll('_', ' '),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${_formatDate(date)} • $refNumber',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return AppColors.error;
      case 'medium':
        return AppColors.warning;
      case 'low':
        return AppColors.success;
      default:
        return AppColors.info;
    }
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
        return AppColors.error;
      case 'medium':
        return AppColors.warning;
      case 'low':
        return AppColors.info;
      default:
        return AppColors.textMuted;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return AppColors.success;
      case 'in_progress':
        return AppColors.info;
      case 'scheduled':
        return AppColors.warning;
      default:
        return AppColors.textMuted;
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
