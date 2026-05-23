import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/token_controller.dart';
import '../../models/token_model.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> with SingleTickerProviderStateMixin {
  final _tokenController = Get.find<TokenController>();
  late TabController _tabController;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tokenController.loadTodayTokens();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<TokenModel> _filterTokens(List<TokenModel> tokens) {
    if (_searchQuery.isEmpty) return tokens;
    
    return tokens.where((token) {
      return token.tokenNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             token.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             token.email.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             token.phone.contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Today\'s Tokens'),
            Tab(text: 'All Tokens'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by token, name, email, or phone',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // Tokens List
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTokensList(true),
                _buildTokensList(false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTokensList(bool todayOnly) {
    return Obx(() {
      if (todayOnly) {
        _tokenController.loadTodayTokens();
      } else {
        _tokenController.loadAllTokens();
      }

      final tokens = _filterTokens(_tokenController.allTokens);

      if (tokens.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.inbox_outlined,
                size: 80,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                _searchQuery.isEmpty ? 'No tokens found' : 'No matching tokens',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: () async {
          if (todayOnly) {
            _tokenController.loadTodayTokens();
          } else {
            _tokenController.loadAllTokens();
          }
        },
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: tokens.length,
          itemBuilder: (context, index) {
            final token = tokens[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: ExpansionTile(
                leading: CircleAvatar(
                  backgroundColor: _getStatusColor(token.status).withOpacity(0.2),
                  child: Text(
                    '${token.queuePosition}',
                    style: TextStyle(
                      color: _getStatusColor(token.status),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  token.tokenNumber,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(token.name),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(token.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    token.status.toUpperCase(),
                    style: TextStyle(
                      color: _getStatusColor(token.status),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailRow('Email', token.email, Icons.email_outlined),
                        const SizedBox(height: 8),
                        _buildDetailRow('Phone', token.phone, Icons.phone_outlined),
                        const SizedBox(height: 8),
                        _buildDetailRow('Purpose', token.purpose, Icons.description_outlined),
                        const SizedBox(height: 8),
                        _buildDetailRow(
                          'Booked At',
                          DateFormat('MMM dd, yyyy - hh:mm a').format(token.createdAt),
                          Icons.calendar_today_outlined,
                        ),
                        const SizedBox(height: 8),
                        _buildDetailRow('Estimated Time', token.estimatedTime, Icons.access_time),
                        
                        const Divider(height: 24),
                        
                        // Action Buttons
                        if (token.status == 'pending')
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    _showConfirmDialog(
                                      'Skip Token',
                                      'Are you sure you want to skip this token?',
                                      () => _tokenController.updateTokenStatus(token.tokenId, 'skipped'),
                                    );
                                  },
                                  icon: const Icon(Icons.skip_next, size: 18),
                                  label: const Text('Skip'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.orange,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    _showConfirmDialog(
                                      'Complete Token',
                                      'Mark this token as completed?',
                                      () => _tokenController.updateTokenStatus(token.tokenId, 'completed'),
                                    );
                                  },
                                  icon: const Icon(Icons.check, size: 18),
                                  label: const Text('Complete'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showConfirmDialog(String title, String message, VoidCallback onConfirm) {
    Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              onConfirm();
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'completed':
        return Colors.green;
      case 'skipped':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
