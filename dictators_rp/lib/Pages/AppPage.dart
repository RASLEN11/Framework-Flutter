import 'package:flutter/material.dart';
import '../Widgets/BottomNavigation.dart';
import '../Widgets/globals.dart';

class AppPage extends StatefulWidget {
  const AppPage({super.key});

  @override
  State<AppPage> createState() => _AppPageState();
}

class _AppPageState extends State<AppPage> {
  int _currentNavPosition = 1; // APP position

  @override
  void initState() {
    super.initState();
  }

  void _onItemSelected(int index) {
    setState(() {
      _currentNavPosition = index;
    });

    switch (index) {
      case 0: // Home
        Navigator.pushNamed(context, '/home');
        break;
      case 1: // App
        // Already on App page
        break;
      case 2: // Store
        Navigator.pushNamed(context, '/store');
        break;
      case 3: // Account
        Navigator.pushNamed(context, '/account');
        break;
    }
  }

  bool _checkLoginAndShowMessage() {
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login to access applications'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.orange,
        ),
      );
      return false;
    }
    return true;
  }

  void _showWhitelistApplication() {
    if (!_checkLoginAndShowMessage()) return;
    Navigator.pushNamed(context, '/whitelist_application');
  }

  void _showPoliceApplication() {
    if (!_checkLoginAndShowMessage()) return;
    Navigator.pushNamed(context, '/police_application');
  }

  void _showSheriffApplication() {
    if (!_checkLoginAndShowMessage()) return;
    Navigator.pushNamed(context, '/sheriff_application');
  }

  void _showStreamerApplication() {
    if (!_checkLoginAndShowMessage()) return;
    Navigator.pushNamed(context, '/streamer_application');
  }

  void _showEMSApplication() {
    if (!_checkLoginAndShowMessage()) return;
    Navigator.pushNamed(context, '/ems_application');
  }

  void _showAdminWhitelistManagement() {
    if (!_checkLoginAndShowMessage()) return;

    // Only Admin can access whitelist management
    if (currentUser?.isAdmin ?? false) {
      Navigator.pushNamed(context, '/admin_whitelist');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Admin privileges required'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Main Content with ScrollView
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Logo and Header Section
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 80),
                      // Logo - With proper error handling
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.transparent,
                        ),
                        child: Image.asset(
                          'assets/images/app.png',
                          width: 60,
                          height: 60,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            // Fallback icon if image doesn't exist
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.apps_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Title - Updated font family and styling
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          'Choose Application',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            fontFamily: 'sans-serif',
                            letterSpacing: 0.03,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // Subtitle
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          currentUser == null
                              ? 'Please login to access applications'
                              : 'Select an application to submit',
                          style: TextStyle(
                            color: const Color(0xFFB0B0B0),
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),

                // Admin Section (only visible to admins)
                if (currentUser?.isAdmin ?? false)
                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      constraints: const BoxConstraints(maxWidth: 500),
                      child: Column(
                        children: [
                          const Text(
                            'Admin Tools',
                            style: TextStyle(
                              color: Colors.amber,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.amber, width: 2),
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: 16),
                                _buildApplicationCard(
                                  icon: Icons.admin_panel_settings,
                                  title: 'Whitelist Management',
                                  subtitle: 'Manage whitelist applications',
                                  onTap: _showAdminWhitelistManagement,
                                  isFirst: true,
                                  isLast: true,
                                  isAdmin: true,
                                ),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                // Applications Container
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    constraints: const BoxConstraints(maxWidth: 500),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        // Whitelist Application
                        _buildApplicationCard(
                          icon: Icons.security,
                          title: 'Whitelist Application',
                          subtitle: 'Apply for server whitelist access',
                          onTap: _showWhitelistApplication,
                          isFirst: true,
                          isLast: false,
                        ),
                        // Police Application
                        _buildApplicationCard(
                          icon: Icons.local_police,
                          title: 'Police Application',
                          subtitle: 'Join the police department',
                          onTap: _showPoliceApplication,
                          isFirst: false,
                          isLast: false,
                        ),
                        // Sheriff Application
                        _buildApplicationCard(
                          icon: Icons.badge,
                          title: 'Sheriff Application',
                          subtitle: 'Apply for sheriff department',
                          onTap: _showSheriffApplication,
                          isFirst: false,
                          isLast: false,
                        ),
                        // Streamer Application
                        _buildApplicationCard(
                          icon: Icons.videocam,
                          title: 'Streamer Application',
                          subtitle: 'Apply for streaming permissions',
                          onTap: _showStreamerApplication,
                          isFirst: false,
                          isLast: false,
                        ),
                        // EMS Application
                        _buildApplicationCard(
                          icon: Icons.medical_services,
                          title: 'EMS Application',
                          subtitle: 'Join emergency medical services',
                          onTap: _showEMSApplication,
                          isFirst: false,
                          isLast: true,
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Login Status Info (Simplified)
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Column(
                      children: [
                        if (currentUser == null)
                          const Text(
                            'Please login to submit applications',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                            textAlign: TextAlign.center,
                          )
                        else
                          const Text(
                            'Click on any application to start the process',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                            textAlign: TextAlign.center,
                          ),
                      ],
                    ),
                  ),
                ),

                // Bottom Spacer
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          ),
          // Bottom Navigation using the custom widget
          BottomNavigation(
            currentPosition: _currentNavPosition,
            onItemSelected: _onItemSelected,
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isFirst,
    required bool isLast,
    bool isAdmin = false,
  }) {
    final bool isUserLoggedIn = currentUser != null;
    final Color borderColor = isAdmin ? Colors.amber : Colors.white;
    final Color iconColor = isAdmin ? Colors.amber : Colors.white;
    final Color textColor = isAdmin ? Colors.amber : Colors.white;

    return Container(
      margin: EdgeInsets.only(left: 16, right: 16, bottom: isLast ? 0 : 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isUserLoggedIn ? onTap : null,
          borderRadius: BorderRadius.circular(10),
          child: Opacity(
            opacity: isUserLoggedIn ? 1.0 : 0.6,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Icon
                  Container(
                    width: 28,
                    height: 28,
                    margin: const EdgeInsets.only(right: 12),
                    child: Icon(icon, color: iconColor, size: 28),
                  ),
                  // Text Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: isAdmin
                                ? Colors.amber.withOpacity(0.8)
                                : const Color(0xFFB0B0B0),
                            fontSize: 13,
                          ),
                        ),
                        if (!isUserLoggedIn) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Login required',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 10,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  // Arrow Icon
                  Icon(
                    Icons.arrow_forward,
                    color: isUserLoggedIn ? iconColor : Colors.grey,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
