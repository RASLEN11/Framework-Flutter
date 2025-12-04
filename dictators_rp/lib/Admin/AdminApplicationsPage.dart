// lib/Admin/AdminApplicationsPage.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Widgets/globals.dart';

class Application {
  final String appType;
  final int id;
  final int userId;
  final String username;
  final String status;
  final String createdAt;
  final Map<String, dynamic> data;

  Application({
    required this.appType,
    required this.id,
    required this.userId,
    required this.username,
    required this.status,
    required this.createdAt,
    required this.data,
  });

  factory Application.fromJson(Map<String, dynamic> json) {
    return Application(
      appType: json['app_type']?.toString() ?? 'unknown',
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      userId: int.tryParse(json['user_id']?.toString() ?? '0') ?? 0,
      username: json['username']?.toString() ?? 'Unknown',
      status: json['status']?.toString() ?? 'pending',
      createdAt: json['created_at']?.toString() ?? '',
      data: json,
    );
  }
}

class AdminApplicationsPage extends StatefulWidget {
  const AdminApplicationsPage({super.key});

  @override
  State<AdminApplicationsPage> createState() => _AdminApplicationsPageState();
}

class _AdminApplicationsPageState extends State<AdminApplicationsPage> {
  List<Application> _applications = [];
  List<Application> _filteredApplications = [];
  bool _isLoading = true;
  String _selectedFilter = 'all';
  String _selectedType = 'all';

  @override
  void initState() {
    super.initState();
    _fetchApplications();
  }

  void _handleBack() {
    Navigator.pop(context);
  }

  Future<void> _fetchApplications() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Build URL with filters
      String url = '${baseUrl}admin/admin_applications_api.php?is_admin=true';

      // Add status filter if not 'all'
      if (_selectedFilter != 'all') {
        url += '&filter_status=$_selectedFilter';
      }

      // Add type filter if not 'all'
      if (_selectedType != 'all') {
        url += '&filter_type=$_selectedType';
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          List<dynamic> appsData = data['data'] ?? [];
          if (mounted) {
            setState(() {
              _applications = appsData
                  .map((appData) => Application.fromJson(appData))
                  .toList();
              _filteredApplications = _applications;
            });
          }
        } else {
          _showErrorSnackBar(data['message'] ?? 'Failed to fetch applications');
        }
      } else {
        _showErrorSnackBar('Server error: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Network error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _applyFilters() {
    // Now we fetch with filters directly from API
    _fetchApplications();
  }

  Future<void> _updateApplicationStatus(
    Application application,
    String newStatus,
  ) async {
    try {
      // Use the unified admin API for status updates
      final response = await http.put(
        Uri.parse('${baseUrl}admin/admin_applications_api.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'application_id': application.id,
          'status': newStatus,
          'admin_id': currentUser?.id,
          'app_type': application.appType,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          _showSuccessSnackBar('Application status updated to $newStatus');
          _fetchApplications(); // Refresh the list
        } else {
          _showErrorSnackBar(data['message'] ?? 'Failed to update application');
        }
      } else {
        _showErrorSnackBar('Server error: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Network error: $e');
    }
  }

  Future<void> _deleteApplication(Application application) async {
    bool confirmDelete = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.white, width: 1),
          ),
          title: const Text(
            'Confirm Delete',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Are you sure you want to delete this ${_getApplicationTypeText(application.appType).toLowerCase()} application? This action cannot be undone.',
            style: const TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirmDelete != true) return;

    try {
      final response = await http.delete(
        Uri.parse('${baseUrl}admin/admin_applications_api.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'application_id': application.id,
          'admin_id': currentUser?.id,
          'app_type': application.appType,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          _showSuccessSnackBar('Application deleted successfully');
          _fetchApplications(); // Refresh the list
        } else {
          _showErrorSnackBar(data['message'] ?? 'Failed to delete application');
        }
      } else {
        _showErrorSnackBar('Server error: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Network error: $e');
    }
  }

  void _showApplicationDetails(Application application) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Colors.white, width: 2),
          ),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${_getApplicationTypeText(application.appType)} Application',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(application.status),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _getStatusText(application.status).toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Applicant: ${application.username} (ID: ${application.userId})',
                  style: TextStyle(color: Colors.grey[400], fontSize: 14),
                ),
                Text(
                  'Submitted: ${_formatDate(application.createdAt)}',
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),

                const SizedBox(height: 20),
                const Divider(color: Colors.white),
                const SizedBox(height: 16),

                // Application Details
                Expanded(
                  child: SingleChildScrollView(
                    child: _buildApplicationDetails(application),
                  ),
                ),

                const SizedBox(height: 20),
                const Divider(color: Colors.white),
                const SizedBox(height: 16),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Update Status:',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButton<String>(
                            value: application.status,
                            dropdownColor: Colors.grey[900],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                            isExpanded: true,
                            onChanged: (String? newValue) {
                              if (newValue != null &&
                                  newValue != application.status) {
                                _updateApplicationStatus(application, newValue);
                                Navigator.of(context).pop();
                              }
                            },
                            items: const [
                              DropdownMenuItem(
                                value: 'pending',
                                child: Text('Pending'),
                              ),
                              DropdownMenuItem(
                                value: 'waiting',
                                child: Text('Waiting'),
                              ),
                              DropdownMenuItem(
                                value: 'approved',
                                child: Text('Approved'),
                              ),
                              DropdownMenuItem(
                                value: 'rejected',
                                child: Text('Rejected'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        Navigator.of(context).pop();
                        _deleteApplication(application);
                      },
                      tooltip: 'Delete Application',
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildApplicationDetails(Application application) {
    switch (application.appType) {
      case 'whitelist':
        return _buildWhitelistDetails(application);
      case 'police':
        return _buildPoliceDetails(application);
      case 'sheriff':
        return _buildSheriffDetails(application);
      case 'ems':
        return _buildEMSDetails(application);
      case 'streamer':
        return _buildStreamerDetails(application);
      default:
        return const Text(
          'Unknown application type',
          style: TextStyle(color: Colors.white),
        );
    }
  }

  Widget _buildWhitelistDetails(Application app) {
    final data = app.data;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailItem(
          'Real Name',
          data['real_file_name']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Age', data['real_life_age']?.toString() ?? 'N/A'),
        _buildDetailItem('Discord ID', data['discord_id']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Character Name',
          data['character_name']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Character Origins',
          data['character_origins']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Character Type',
          data['character_type']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'ROIP Definition',
          data['definition_roippley']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Free Info Examples',
          data['free_info_examples']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'New Life Rule',
          data['new_life_rule']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'New Hostages',
          data['new_hostages']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Character Backstory',
          data['character_backstory']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Objectives', data['objectives']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Scenario Experience',
          data['scenario_experience']?.toString() ?? 'N/A',
        ),
      ],
    );
  }

  Widget _buildPoliceDetails(Application app) {
    final data = app.data;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailItem('Full Name', data['full_name']?.toString() ?? 'N/A'),
        _buildDetailItem('Age', data['age']?.toString() ?? 'N/A'),
        _buildDetailItem('Discord ID', data['discord_id']?.toString() ?? 'N/A'),
        _buildDetailItem('Timezone', data['timezone']?.toString() ?? 'N/A'),
        _buildDetailItem('Play Time', data['play_time']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Previous Experience',
          data['previous_experience']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Motivation', data['motivation']?.toString() ?? 'N/A'),
        _buildDetailItem('Strengths', data['strengths']?.toString() ?? 'N/A'),
        _buildDetailItem('Weaknesses', data['weaknesses']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Scenario Handling',
          data['scenario_handling']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Availability',
          data['availability']?.toString() ?? 'N/A',
        ),
      ],
    );
  }

  Widget _buildSheriffDetails(Application app) {
    final data = app.data;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailItem('Real Name', data['real_name']?.toString() ?? 'N/A'),
        _buildDetailItem('Age', data['age']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Character Name',
          data['character_name']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Experience', data['experience']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Played Sheriff Before',
          data['played_sheriff']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Previous Rank',
          data['previous_rank']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Why Law Enforcement',
          data['why_law_enforcement']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Difference from Others',
          data['difference']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Goals', data['goal']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Preferred Unit',
          data['preferred_unit']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Preferred Division',
          data['preferred_division']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Role Assumption',
          data['role_assumption']?.toString() ?? 'N/A',
        ),
      ],
    );
  }

  Widget _buildEMSDetails(Application app) {
    final data = app.data;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailItem(
          'Discord Name',
          data['discord_name']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Age', data['age']?.toString() ?? 'N/A'),
        _buildDetailItem('Discord ID', data['discord_id']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Character Name',
          data['character_name']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Position', data['position']?.toString() ?? 'N/A'),
        _buildDetailItem('Backstory', data['backstory']?.toString() ?? 'N/A'),
        _buildDetailItem('Objective', data['objective']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Gun Fight Reaction',
          data['gun_fight_reaction']?.toString() ?? 'N/A',
        ),
        _buildDetailItem(
          'Certification',
          data['certification']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Experience', data['experience']?.toString() ?? 'N/A'),
        _buildDetailItem('Why EMS', data['why_ems']?.toString() ?? 'N/A'),
        _buildDetailItem('Hours Available', data['hours']?.toString() ?? 'N/A'),
      ],
    );
  }

  Widget _buildStreamerDetails(Application app) {
    final data = app.data;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailItem(
          'Discord Name',
          data['discord_name']?.toString() ?? 'N/A',
        ),
        _buildDetailItem('Age', data['age']?.toString() ?? 'N/A'),
        _buildDetailItem('Discord ID', data['discord_id']?.toString() ?? 'N/A'),
        _buildDetailItem('Platform', data['platform']?.toString() ?? 'N/A'),
        _buildDetailItem(
          'Channel Link',
          data['channel_link']?.toString() ?? 'N/A',
        ),
      ],
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label:',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(color: Colors.grey[400], fontSize: 13),
            overflow: TextOverflow.visible,
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'waiting':
        return Colors.blue;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return 'Pending Review';
      case 'waiting':
        return 'Waiting';
      case 'approved':
        return 'Approved';
      case 'rejected':
        return 'Rejected';
      default:
        return 'Unknown';
    }
  }

  String _getApplicationTypeText(String appType) {
    switch (appType) {
      case 'whitelist':
        return 'Whitelist';
      case 'police':
        return 'Police Department';
      case 'sheriff':
        return 'Sheriff Department';
      case 'ems':
        return 'EMS Department';
      case 'streamer':
        return 'Streamer Program';
      default:
        return 'Application';
    }
  }

  IconData _getApplicationIcon(String appType) {
    switch (appType) {
      case 'whitelist':
        return Icons.security;
      case 'police':
        return Icons.local_police;
      case 'sheriff':
        return Icons.badge;
      case 'ems':
        return Icons.medical_services;
      case 'streamer':
        return Icons.videocam;
      default:
        return Icons.description;
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateString;
    }
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar with Back Button
            _buildTopBar(),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  children: [
                    // Applications Logo
                    _buildApplicationsLogo(),
                    // Title
                    _buildTitleSection(),
                    // Filter Cards
                    _buildFilterCards(),
                    // Applications List Card
                    _buildApplicationsListCard(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 74,
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: _handleBack,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(18),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_back, color: Colors.white, size: 18),
                  SizedBox(width: 6),
                  Text(
                    'Back',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          // Refresh Button
          GestureDetector(
            onTap: _fetchApplications,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(18),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.refresh, color: Colors.white, size: 18),
                  SizedBox(width: 6),
                  Text(
                    'Refresh',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationsLogo() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: const Icon(Icons.apps, color: Colors.white, size: 80),
    );
  }

  Widget _buildTitleSection() {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: const Text(
        'Manage Applications',
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFilterCards() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.only(top: 24, left: 20, right: 20),
      child: Column(
        children: [
          // Status Filter
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.white, width: 2),
            ),
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Filter by Status',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildFilterChip('All', 'all', _selectedFilter),
                      _buildFilterChip('Pending', 'pending', _selectedFilter),
                      _buildFilterChip('Waiting', 'waiting', _selectedFilter),
                      _buildFilterChip('Approved', 'approved', _selectedFilter),
                      _buildFilterChip('Rejected', 'rejected', _selectedFilter),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Type Filter
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.white, width: 2),
            ),
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Filter by Type',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildFilterChip('All', 'all', _selectedType),
                      _buildFilterChip('Whitelist', 'whitelist', _selectedType),
                      _buildFilterChip('Police', 'police', _selectedType),
                      _buildFilterChip('Sheriff', 'sheriff', _selectedType),
                      _buildFilterChip('EMS', 'ems', _selectedType),
                      _buildFilterChip('Streamer', 'streamer', _selectedType),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value, String selectedValue) {
    final isSelected = selectedValue == value;
    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.white,
          fontSize: 12,
        ),
      ),
      selected: isSelected,
      backgroundColor: Colors.grey[800],
      selectedColor: Colors.white,
      checkmarkColor: Colors.black,
      onSelected: (bool selected) {
        setState(() {
          if (selected) {
            if (label == 'All' ||
                label == 'Pending' ||
                label == 'Waiting' ||
                label == 'Approved' ||
                label == 'Rejected') {
              _selectedFilter = value;
            } else {
              _selectedType = value;
            }
            _applyFilters();
          }
        });
      },
    );
  }

  Widget _buildApplicationsListCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.only(top: 24, left: 20, right: 20),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Applications List',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Total: ${_filteredApplications.length}',
                    style: TextStyle(color: Colors.grey[400], fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              if (_isLoading)
                _buildLoadingIndicator()
              else if (_filteredApplications.isEmpty)
                _buildEmptyState()
              else
                _buildApplicationsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: const Column(
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          SizedBox(height: 16),
          Text(
            'Loading applications...',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          const Icon(Icons.description, color: Colors.grey, size: 60),
          const SizedBox(height: 16),
          const Text(
            'No applications found',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedFilter != 'all' || _selectedType != 'all'
                ? 'Try adjusting your filters'
                : 'There are no applications in the system',
            style: const TextStyle(color: Color(0xFF888888), fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationsList() {
    return Container(
      constraints: const BoxConstraints(maxHeight: 500),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: _filteredApplications.length,
        itemBuilder: (context, index) {
          final application = _filteredApplications[index];
          return _buildApplicationCard(application);
        },
      ),
    );
  }

  Widget _buildApplicationCard(Application application) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey[900]!.withOpacity(0.3),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showApplicationDetails(application),
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Application Icon
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: _getStatusColor(application.status).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: _getStatusColor(application.status),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    _getApplicationIcon(application.appType),
                    color: _getStatusColor(application.status),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),

                // Application Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getApplicationTypeText(application.appType),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Applicant: ${application.username}',
                        style: TextStyle(color: Colors.grey[400], fontSize: 12),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(application.status),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _getStatusText(application.status),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _formatDate(application.createdAt),
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // View Details Icon
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
