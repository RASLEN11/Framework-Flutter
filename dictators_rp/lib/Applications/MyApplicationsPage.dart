// lib/Applications/MyApplicationsPage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class MyApplicationsPage extends StatefulWidget {
  const MyApplicationsPage({super.key});

  @override
  State<MyApplicationsPage> createState() => _MyApplicationsPageState();
}

class _MyApplicationsPageState extends State<MyApplicationsPage> {
  List<dynamic> _applications = [];
  bool _isLoading = true;
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    _loadApplications();
  }

  Future<void> _loadApplications() async {
    if (currentUser == null) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.get(
        Uri.parse(
          '${baseUrl}applications/applications_api.php?user_id=${currentUser!.id}&filter=$_selectedFilter',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          setState(() {
            _applications = data['data'] ?? [];
            _isLoading = false;
          });
        } else {
          throw Exception(data['message'] ?? 'Failed to load applications');
        }
      } else {
        throw Exception(
          'HTTP ${response.statusCode}: Failed to load applications',
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading applications: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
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
    switch (status.toLowerCase()) {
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

  String _getApplicationType(String appType) {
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

  void _viewApplicationDetails(Map<String, dynamic> application) {
    final appType = application['app_type'];
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.white, width: 2),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${_getApplicationType(appType)} Application',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(application['status']),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _getStatusText(application['status']).toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  if (appType == 'whitelist')
                    ..._buildWhitelistDetails(application),
                  if (appType == 'police') ..._buildPoliceDetails(application),
                  if (appType == 'sheriff')
                    ..._buildSheriffDetails(application),
                  if (appType == 'ems') ..._buildEMSDetails(application),
                  if (appType == 'streamer')
                    ..._buildStreamerDetails(application),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: const Text('Close'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildWhitelistDetails(Map<String, dynamic> app) {
    return [
      _buildDetailItem(
        'Character Name',
        app['character_name']?.toString() ?? 'N/A',
      ),
      _buildDetailItem('Real Name', app['full_name']?.toString() ?? 'N/A'),
      _buildDetailItem('Age', app['age']?.toString() ?? 'N/A'),
      _buildDetailItem('Discord ID', app['discord_id']?.toString() ?? 'N/A'),
      _buildDetailItem(
        'Character Origins',
        app['character_origins']?.toString() ?? 'N/A',
      ),
      _buildDetailItem('Submitted', _formatDate(app['created_at'])),
    ];
  }

  List<Widget> _buildPoliceDetails(Map<String, dynamic> app) {
    return [
      _buildDetailItem('Full Name', app['full_name']?.toString() ?? 'N/A'),
      _buildDetailItem('Age', app['age']?.toString() ?? 'N/A'),
      _buildDetailItem('Discord ID', app['discord_id']?.toString() ?? 'N/A'),
      _buildDetailItem('Timezone', app['timezone']?.toString() ?? 'N/A'),
      _buildDetailItem('Play Time', app['play_time']?.toString() ?? 'N/A'),
      _buildDetailItem(
        'Previous Experience',
        app['previous_experience']?.toString() ?? 'N/A',
      ),
      _buildDetailItem('Submitted', _formatDate(app['created_at'])),
    ];
  }

  List<Widget> _buildSheriffDetails(Map<String, dynamic> app) {
    return [
      _buildDetailItem('Real Name', app['full_name']?.toString() ?? 'N/A'),
      _buildDetailItem('Age', app['age']?.toString() ?? 'N/A'),
      _buildDetailItem(
        'Character Name',
        app['character_name']?.toString() ?? 'N/A',
      ),
      _buildDetailItem('Discord ID', app['discord_id']?.toString() ?? 'N/A'),
      _buildDetailItem(
        'Previous Experience',
        app['experience']?.toString() ?? 'N/A',
      ),
      _buildDetailItem('Submitted', _formatDate(app['created_at'])),
    ];
  }

  List<Widget> _buildEMSDetails(Map<String, dynamic> app) {
    return [
      _buildDetailItem('Discord Name', app['full_name']?.toString() ?? 'N/A'),
      _buildDetailItem('Age', app['age']?.toString() ?? 'N/A'),
      _buildDetailItem(
        'Character Name',
        app['character_name']?.toString() ?? 'N/A',
      ),
      _buildDetailItem('Discord ID', app['discord_id']?.toString() ?? 'N/A'),
      _buildDetailItem('Position', app['position']?.toString() ?? 'N/A'),
      _buildDetailItem('Hours Available', app['hours']?.toString() ?? 'N/A'),
      _buildDetailItem('Submitted', _formatDate(app['created_at'])),
    ];
  }

  List<Widget> _buildStreamerDetails(Map<String, dynamic> app) {
    return [
      _buildDetailItem('Discord Name', app['full_name']?.toString() ?? 'N/A'),
      _buildDetailItem('Age', app['age']?.toString() ?? 'N/A'),
      _buildDetailItem('Discord ID', app['discord_id']?.toString() ?? 'N/A'),
      _buildDetailItem('Platform', app['platform']?.toString() ?? 'N/A'),
      _buildDetailItem(
        'Channel Link',
        app['channel_link']?.toString() ?? 'N/A',
      ),
      _buildDetailItem('Submitted', _formatDate(app['created_at'])),
    ];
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
            style: const TextStyle(color: Colors.grey, fontSize: 13),
            overflow: TextOverflow.ellipsis,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';

    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  void _handleBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Header
          _buildHeader(),
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Filter Section
                        _buildFilterSection(),
                        const SizedBox(height: 16),

                        // Main Applications Container
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          constraints: const BoxConstraints(maxWidth: 500),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 24),

                              // Applications List
                              _buildApplicationsList(),

                              const SizedBox(height: 24),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),

                // Loading Overlay
                if (_isLoading)
                  Container(
                    color: Colors.black.withOpacity(0.7),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Loading Applications...',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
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
      padding: const EdgeInsets.only(top: 60, left: 16, right: 16, bottom: 16),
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
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
          // Title
          const Expanded(
            child: Text(
              'My Applications',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Spacer(),
          // Refresh Button
          GestureDetector(
            onTap: _loadApplications,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(18),
              ),
              padding: const EdgeInsets.all(10),
              child: const Icon(Icons.refresh, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      constraints: const BoxConstraints(maxWidth: 500),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedFilter,
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                  dropdownColor: Colors.black,
                  style: const TextStyle(color: Colors.white),
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'all',
                      child: Text('All Applications'),
                    ),
                    DropdownMenuItem(
                      value: 'whitelist',
                      child: Text('Whitelist'),
                    ),
                    DropdownMenuItem(
                      value: 'police',
                      child: Text('Police Department'),
                    ),
                    DropdownMenuItem(
                      value: 'sheriff',
                      child: Text('Sheriff Department'),
                    ),
                    DropdownMenuItem(
                      value: 'ems',
                      child: Text('EMS Department'),
                    ),
                    DropdownMenuItem(
                      value: 'streamer',
                      child: Text('Streamer Program'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedFilter = value!;
                    });
                    _loadApplications();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationsList() {
    if (_applications.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.description, color: Colors.grey, size: 60),
            SizedBox(height: 16),
            Text(
              'No applications found',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'You haven\'t submitted any applications yet',
              style: TextStyle(color: Color(0xFF888888), fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: _applications
            .map((app) => _buildApplicationCard(app))
            .toList(),
      ),
    );
  }

  Widget _buildApplicationCard(Map<String, dynamic> application) {
    final appType = application['app_type'];
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _viewApplicationDetails(application),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _getStatusColor(application['status']),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    _getApplicationIcon(appType),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getApplicationType(appType),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Status: ${_getStatusText(application['status'])}',
                        style: TextStyle(
                          color: _getStatusColor(application['status']),
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        'Submitted: ${_formatDate(application['created_at'])}',
                        style: const TextStyle(
                          color: Color(0xFFB0B0B0),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
