import '../models/alert_model.dart';
import '../models/document_model.dart';
import '../models/task_model.dart';
import '../models/user_model.dart';

class MockDataService {
  static List<AlertModel> getAlertsForRole(String role) {
    switch (role) {
      case 'Station Controller':
        return [
          AlertModel(
            id: '1',
            title: 'Platform 3 Signal Malfunction',
            description: 'Signal system showing amber continuously',
            severity: 'high',
            timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
            acknowledged: false,
            sourceDocument: 'Technical Report TR-2024-001',
            category: 'Operations',
          ),
          AlertModel(
            id: '2',
            title: 'Train KM101 Delayed',
            description: '15-minute delay due to passenger boarding issue',
            severity: 'medium',
            timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
            acknowledged: true,
            sourceDocument: 'Operations Log OL-2024-045',
            category: 'Schedule',
          ),
        ];
      case 'Safety Officer':
        return [
          AlertModel(
            id: '3',
            title: 'Fire Safety Drill Due',
            description: 'Quarterly fire safety drill scheduled for next week',
            severity: 'medium',
            timestamp: DateTime.now().subtract(const Duration(hours: 2)),
            acknowledged: false,
            sourceDocument: 'Safety Circular SC-2024-012',
            category: 'Compliance',
          ),
        ];
      default:
        return [];
    }
  }

  static List<TaskModel> getTasksForRole(String role) {
    switch (role) {
      case 'Rolling Stock Engineer':
        return [
          TaskModel(
            id: '1',
            title: 'Engine Maintenance Check',
            description: 'Perform scheduled maintenance on Engine Unit 205',
            status: 'pending',
            priority: 'high',
            dueDate: DateTime.now().add(const Duration(days: 2)),
            assignedTo: 'John Doe',
            category: 'Maintenance',
            sourceDocument: 'Maintenance Schedule MS-2024-Q4',
          ),
          TaskModel(
            id: '2',
            title: 'Brake System Inspection',
            description: 'Monthly brake system inspection for all units',
            status: 'completed',
            priority: 'medium',
            dueDate: DateTime.now().subtract(const Duration(days: 1)),
            completedDate: DateTime.now().subtract(const Duration(hours: 6)),
            assignedTo: 'Jane Smith',
            category: 'Inspection',
            sourceDocument: 'Safety Protocol SP-2024-008',
          ),
        ];
      default:
        return [];
    }
  }

  static List<DocumentModel> getDocumentsForRole(String role) {
    return [
      DocumentModel(
        id: '1',
        title: 'Operations Manual 2024',
        type: 'Manual',
        description: 'Complete operations manual for metro rail system',
        dateCreated: DateTime.now().subtract(const Duration(days: 30)),
        dateModified: DateTime.now().subtract(const Duration(days: 5)),
        department: 'Operations',
        filePath: '/docs/operations_manual_2024.pdf',
        tags: ['operations', 'manual', 'procedures'],
        priority: 'high',
      ),
      DocumentModel(
        id: '2',
        title: 'Safety Guidelines',
        type: 'Guidelines',
        description: 'Updated safety guidelines and protocols',
        dateCreated: DateTime.now().subtract(const Duration(days: 15)),
        dateModified: DateTime.now().subtract(const Duration(days: 2)),
        department: 'Safety',
        filePath: '/docs/safety_guidelines.pdf',
        tags: ['safety', 'guidelines', 'protocols'],
        priority: 'high',
      ),
    ];
  }

  static UserModel getMockUser() {
    return UserModel(
      id: '1',
      name: 'Rajesh Kumar',
      email: 'rajesh.kumar@kmrl.co.in',
      role: 'Station Controller',
      department: 'Operations',
      profileImage: 'assets/images/profile_placeholder.png',
    );
  }

  static Map<String, dynamic> getDashboardStats(String role) {
    switch (role) {
      case 'Executive Director':
        return {
          'safety_score': 92,
          'compliance_score': 88,
          'operational_efficiency': 94,
          'pending_approvals': 7,
          'critical_alerts': 3,
          'budget_utilization': 76,
        };
      case 'Procurement Officer':
        return {
          'pending_invoices': 15,
          'approved_pos': 23,
          'budget_remaining': 2500000,
          'vendor_payments': 12,
        };
      default:
        return {};
    }
  }
}
