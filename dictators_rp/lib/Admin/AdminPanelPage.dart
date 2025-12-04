// lib/Admin/AdminPanelPage.dart
import 'package:flutter/material.dart';
import 'AdminUsersPage.dart';
import 'AdminApplicationsPage.dart';
import 'AdminStoreManagementPage.dart';

class AdminPanelPage extends StatefulWidget {
  const AdminPanelPage({super.key});

  @override
  State<AdminPanelPage> createState() => _AdminPanelPageState();
}

class _AdminPanelPageState extends State<AdminPanelPage> {
  void _handleBack() {
    Navigator.pop(context);
  }

  void _handleManageApplications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminApplicationsPage()),
    );
  }

  void _handleManageStore() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminStoreManagementPage()),
    );
  }

  void _handleManageUsers() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminUsersPage()),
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
                child: Container(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    children: [
                      // Admin Logo
                      _buildAdminLogo(),
                      // Title
                      _buildTitleSection(),
                      // Quick Actions Card
                      _buildQuickActionsCard(),
                      const SizedBox(height: 40), // Bottom spacer
                    ],
                  ),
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
        ],
      ),
    );
  }

  Widget _buildAdminLogo() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: const Icon(
        Icons.admin_panel_settings,
        color: Colors.white,
        size: 80,
      ),
    );
  }

  Widget _buildTitleSection() {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: const Text(
        'Admin Panel',
        style: TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.05,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildQuickActionsCard() {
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
              const Text(
                'Quick Actions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Manage Applications Button
              _buildAdminActionButton(
                icon: Icons.apps,
                title: 'Manage Applications',
                onTap: _handleManageApplications,
              ),
              const SizedBox(height: 12),
              // Manage Store Button
              _buildAdminActionButton(
                icon: Icons.store,
                title: 'Manage Store',
                onTap: _handleManageStore,
              ),
              const SizedBox(height: 12),
              // Manage Users Button
              _buildAdminActionButton(
                icon: Icons.people,
                title: 'Manage Users',
                onTap: _handleManageUsers,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdminActionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 1),
          borderRadius: BorderRadius.circular(12),
          color: Colors.transparent,
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
