import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class LegalFeedScreen extends StatefulWidget {
  const LegalFeedScreen({super.key});

  @override
  State<LegalFeedScreen> createState() => _LegalFeedScreenState();
}

class _LegalFeedScreenState extends State<LegalFeedScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  List<String> bookmarkedClauses = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              hintText: 'Search contracts, clauses, keywords...',
              prefixIcon: Icon(Icons.search),
            ),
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
              Tab(text: 'Extracts'),
              Tab(text: 'Contracts'),
              Tab(text: 'Bookmarks'),
            ],
          ),
        ),

        // Tab Content
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildExtractsTab(),
              _buildContractsTab(),
              _buildBookmarksTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExtractsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildExtractCard(
          'Penalty Clause - Vendor Agreement',
          'In case of delay beyond the agreed timeline, vendor shall be liable to pay penalty at 0.5% per week of delay subject to maximum of 10% of contract value.',
          'Vendor Agreement VA-2024-045',
          'Section 12.3',
          DateTime.now().subtract(const Duration(days: 2)),
          true,
        ),
        _buildExtractCard(
          'Liability Limitation',
          'Neither party shall be liable for any indirect, incidental, special, consequential or punitive damages arising out of this agreement.',
          'Service Contract SC-2024-023',
          'Section 8.7',
          DateTime.now().subtract(const Duration(days: 5)),
          false,
        ),
        _buildExtractCard(
          'Termination Clause',
          'Either party may terminate this agreement with 90 days written notice. Upon termination, all obligations shall cease except those expressly stated to survive.',
          'Maintenance Agreement MA-2024-012',
          'Section 15.2',
          DateTime.now().subtract(const Duration(days: 7)),
          false,
        ),
        _buildExtractCard(
          'Intellectual Property Rights',
          'All intellectual property created under this agreement shall remain the property of KMRL, with vendor retaining rights to pre-existing IP.',
          'Technology Contract TC-2024-008',
          'Section 9.1',
          DateTime.now().subtract(const Duration(days: 10)),
          true,
        ),
      ],
    );
  }

  Widget _buildContractsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildContractCard(
          'Rolling Stock Maintenance Agreement',
          'Comprehensive maintenance contract for metro rail cars',
          'MA-2024-001',
          'Active',
          DateTime(2024, 1, 15),
          DateTime(2027, 1, 14),
          '₹45.5 Cr',
        ),
        _buildContractCard(
          'Platform Screen Door Service',
          'Installation and maintenance of platform screen doors',
          'SC-2024-012',
          'Active',
          DateTime(2024, 3, 20),
          DateTime(2026, 3, 19),
          '₹12.8 Cr',
        ),
        _buildContractCard(
          'Ticketing System Upgrade',
          'Smart card and mobile ticketing system implementation',
          'TC-2024-005',
          'Under Review',
          DateTime(2024, 6, 1),
          DateTime(2026, 5, 31),
          '₹8.2 Cr',
        ),
        _buildContractCard(
          'Security Services Agreement',
          'Comprehensive security services for all stations',
          'SA-2024-018',
          'Active',
          DateTime(2024, 4, 10),
          DateTime(2025, 4, 9),
          '₹15.6 Cr',
        ),
      ],
    );
  }

  Widget _buildBookmarksTab() {
    return bookmarkedClauses.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.bookmark_outline,
                  size: 64,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(height: 16),
                const Text(
                  'No bookmarked clauses',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Bookmark important clauses from the Extracts tab',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bookmarkedClauses.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text('Bookmarked Clause ${index + 1}'),
                  subtitle: Text(bookmarkedClauses[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.bookmark_remove),
                    onPressed: () {
                      setState(() {
                        bookmarkedClauses.removeAt(index);
                      });
                    },
                  ),
                ),
              );
            },
          );
  }

  Widget _buildExtractCard(
    String title,
    String content,
    String contract,
    String section,
    DateTime extractedDate,
    bool isBookmarked,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
                    color:
                        isBookmarked ? AppColors.warning : AppColors.textMuted,
                  ),
                  onPressed: () {
                    setState(() {
                      if (isBookmarked) {
                        bookmarkedClauses.remove(content);
                      } else {
                        bookmarkedClauses.add(content);
                      }
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                content,
                style: const TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.description, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  contract,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.location_on, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  section,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  'Extracted ${_formatDate(extractedDate)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text('View Contract'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContractCard(
    String title,
    String description,
    String contractId,
    String status,
    DateTime startDate,
    DateTime endDate,
    String value,
  ) {
    final statusColor = _getContractStatusColor(status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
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
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.badge, size: 16, color: Colors.grey.shade600),
                      const SizedBox(width: 4),
                      Text(
                        contractId,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        value,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.calendar_today,
                          size: 16, color: Colors.grey.shade600),
                      const SizedBox(width: 4),
                      Text(
                        '${_formatDate(startDate)} - ${_formatDate(endDate)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${_calculateRemainingDays(endDate)} days remaining',
                        style: TextStyle(
                          fontSize: 12,
                          color: _calculateRemainingDays(endDate) < 90
                              ? AppColors.warning
                              : Colors.grey.shade600,
                          fontWeight: _calculateRemainingDays(endDate) < 90
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.visibility, size: 16),
                    label: const Text('View Contract'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.search, size: 16),
                    label: const Text('Search Clauses'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getContractStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return AppColors.success;
      case 'under review':
        return AppColors.warning;
      case 'expired':
        return AppColors.error;
      case 'draft':
        return AppColors.info;
      default:
        return AppColors.textMuted;
    }
  }

  int _calculateRemainingDays(DateTime endDate) {
    final now = DateTime.now();
    return endDate.difference(now).inDays;
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }
}
