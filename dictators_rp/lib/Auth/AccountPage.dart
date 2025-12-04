// lib/Auth/AccountPage.dart
import 'package:flutter/material.dart';
import '../Widgets/BottomNavigation.dart';
import '../Widgets/globals.dart';
import 'LoginPage.dart';
import 'EditProfilePage.dart';
import '../Applications/MyApplicationsPage.dart'; // Add this import
import '../Admin/AdminPanelPage.dart'; // Add this import

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  int _currentNavPosition = 3; // ACCOUNT position

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  void _checkLoginStatus() {
    // Sync with global login state
    setState(() {});
  }

  void _onItemSelected(int index) {
    setState(() {
      _currentNavPosition = index;
    });

    // Only navigate if we're not already on the target page
    if (index != 3) {
      switch (index) {
        case 0: // Home
          Navigator.pushReplacementNamed(context, '/home');
          break;
        case 1: // App
          Navigator.pushReplacementNamed(context, '/app');
          break;
        case 2: // Store
          Navigator.pushReplacementNamed(context, '/store');
          break;
        case 3: // Account
          // Already on Account page
          break;
      }
    }
  }

  void _handleLogout() {
    // Clear global user state
    currentUser = null;

    setState(() {});

    _showCustomSnackBar(
      message: 'Logged out successfully',
      backgroundColor: Colors.green,
      icon: Icons.check_circle,
    );
  }

  void _handleLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    ).then((result) {
      if (result != null && result is User) {
        // Update global state
        currentUser = result;
        setState(() {});

        _showCustomSnackBar(
          message: 'Welcome ${currentUser!.username}!',
          backgroundColor: Colors.green,
          icon: Icons.check_circle,
        );
      }
    });
  }

  void _handleBack() {
    // Navigate to home page instead of just popping
    Navigator.pushReplacementNamed(context, '/home');
  }

  void _handleMyApplications() {
    // Navigate to the real MyApplicationsPage
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MyApplicationsPage()),
    );
  }

  void _handleEditProfile() {
    // Navigate to the real EditProfilePage
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditProfilePage()),
    ).then((result) {
      // Refresh the account page when returning from edit profile
      setState(() {});
    });
  }

  void _handleAdminPanel() {
    // Navigate to the real AdminPanelPage
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminPanelPage()),
    );
  }

  void _handleDeleteAccount() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.red, width: 2),
          ),
          title: const Text(
            'Delete Account',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            'Are you sure you want to delete your account? This action cannot be undone.',
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showCustomSnackBar(
                  message: 'Account deletion feature coming soon',
                  backgroundColor: Colors.orange,
                  icon: Icons.info,
                );
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _handleLogoutAccount() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.red, width: 2),
          ),
          title: const Text(
            'Logout Account',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            'Are you sure you want to logout from your account?',
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _handleLogout();
              },
              child: const Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _showCustomSnackBar({
    required String message,
    required Color backgroundColor,
    required IconData icon,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        elevation: 6,
      ),
    );
  }

  bool get _isLoggedIn => currentUser != null;
  User? get _currentUser => currentUser;
  bool get _isRegularUser => _currentUser != null && !(_currentUser!.isAdmin);

  @override
  Widget build(BuildContext context) {
    // If user is not logged in, show login interface within AccountPage
    if (!_isLoggedIn) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            children: [
              // Top Bar with Back Button only (no logout when not logged in)
              _buildTopBar(loggedIn: false),
              // Login Prompt Content
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                        size: 80,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Please Login',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'You need to be logged in to view your account',
                        style: TextStyle(color: Color(0xFFB0B0B0)),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      Container(
                        width: 200,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            side: const BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Bottom Navigation using the custom widget - Consistent with HomePage
              BottomNavigation(
                currentPosition: _currentNavPosition,
                onItemSelected: _onItemSelected,
              ),
            ],
          ),
        ),
      );
    }

    // If user is logged in, show AccountPage
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar with Back and Logout Buttons
            _buildTopBar(loggedIn: true),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    children: [
                      // Account Logo
                      _buildAccountLogo(),
                      // Title
                      _buildTitleSection(),
                      // User Info Card
                      _buildUserInfoCard(),
                      const SizedBox(height: 24),
                      // Quick Actions Card
                      _buildQuickActionsCard(),
                      const SizedBox(height: 24),
                      // Danger Zone Card
                      _buildDangerZoneCard(),
                      const SizedBox(height: 40), // Bottom spacer
                    ],
                  ),
                ),
              ),
            ),
            // Bottom Navigation using the custom widget - Consistent with HomePage
            BottomNavigation(
              currentPosition: _currentNavPosition,
              onItemSelected: _onItemSelected,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar({required bool loggedIn}) {
    return Container(
      height: 74,
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: _handleBack,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(18),
                color: Colors.transparent,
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
          // Logout Button (only show when logged in)
          if (loggedIn)
            GestureDetector(
              onTap:
                  _handleLogoutAccount, // Updated to use the confirmation dialog
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFFF3B30), width: 2),
                  borderRadius: BorderRadius.circular(18),
                  color: Colors.transparent,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.logout, color: Color(0xFFFF3B30), size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Logout',
                      style: TextStyle(
                        color: Color(0xFFFF3B30),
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

  Widget _buildAccountLogo() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: const Icon(Icons.person, color: Colors.white, size: 80),
    );
  }

  Widget _buildTitleSection() {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        _currentUser?.isAdmin ?? false ? 'Admin Account' : 'My Account',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.05,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildUserInfoCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.only(top: 32, left: 36, right: 36),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Column(
            children: [
              Text(
                'Welcome, ${_currentUser?.username ?? 'User'}!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              // Email Info
              Row(
                children: [
                  const Icon(Icons.email, color: Colors.white, size: 16),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Email: ${_currentUser?.email ?? 'N/A'}',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Role Info
              Row(
                children: [
                  Icon(
                    _currentUser?.isAdmin ?? false
                        ? Icons.admin_panel_settings
                        : Icons.person,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Role: ${_currentUser?.role ?? 'Member'}',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionsCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.symmetric(horizontal: 36),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Column(
            children: [
              const Text(
                'Quick Actions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // My Applications Button (show only for regular users, not admins)
              if (_isRegularUser)
                Column(
                  children: [
                    _buildActionButton(
                      icon: Icons.apps,
                      title: 'My Applications',
                      onTap: _handleMyApplications,
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              // Edit Profile Button
              _buildActionButton(
                icon: Icons.edit,
                title: 'Edit Profile',
                onTap: _handleEditProfile,
              ),
              const SizedBox(height: 12),
              // Admin Panel Button (only show for admins)
              if (_currentUser?.isAdmin ?? false)
                _buildActionButton(
                  icon: Icons.admin_panel_settings,
                  title: 'Admin Panel',
                  onTap: _handleAdminPanel,
                  isAdmin: true,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isAdmin = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          border: Border.all(
            color: isAdmin ? Colors.white : Colors.white,
            width: isAdmin ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: Colors.transparent,
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: isAdmin ? Colors.white : Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isAdmin ? Colors.white : Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward,
              color: isAdmin ? Colors.white : Colors.white,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDangerZoneCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.symmetric(horizontal: 36),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFFF3B30), width: 2),
        ),
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFFF3B30), width: 2),
          ),
          child: Column(
            children: [
              const Text(
                'Danger Zone',
                style: TextStyle(
                  color: Color(0xFFFF3B30),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              const SizedBox(height: 12),
              // Delete Account Button
              GestureDetector(
                onTap: _handleDeleteAccount,
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFF3B30),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.transparent,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Row(
                    children: [
                      Icon(Icons.delete, color: Color(0xFFFF3B30), size: 20),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Delete Account',
                          style: TextStyle(
                            color: Color(0xFFFF3B30),
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.warning_amber,
                        color: Color(0xFFFF3B30),
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
