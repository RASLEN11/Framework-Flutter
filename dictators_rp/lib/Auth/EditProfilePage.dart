// lib/Auth/EditProfilePage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isLoading = false;
  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    if (currentUser != null) {
      _usernameController.text = currentUser!.username;
      _emailController.text = currentUser!.email;
    }
  }

  void _handleBack() {
    Navigator.pop(context);
  }

  Future<void> _updateProfile() async {
    if (_usernameController.text.isEmpty || _emailController.text.isEmpty) {
      _showSnackBar('Please fill in all fields', Colors.red);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}auth/edit_profile.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'action': 'update_profile',
          'user_id': currentUser?.id,
          'username': _usernameController.text,
          'email': _emailController.text,
        }),
      );

      final data = json.decode(response.body);

      if (data['success']) {
        // Update global user data
        if (currentUser != null) {
          currentUser = User(
            id: currentUser!.id,
            username: _usernameController.text,
            email: _emailController.text,
            role: currentUser!.role,
          );
        }

        _showSnackBar('Profile updated successfully', Colors.green);
        setState(() {});
      } else {
        _showSnackBar(data['message'], Colors.red);
      }
    } catch (e) {
      _showSnackBar('Network error: $e', Colors.red);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _changePassword() async {
    if (_currentPasswordController.text.isEmpty ||
        _newPasswordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      _showSnackBar('Please fill in all password fields', Colors.red);
      return;
    }

    if (_newPasswordController.text != _confirmPasswordController.text) {
      _showSnackBar('New passwords do not match', Colors.red);
      return;
    }

    if (_newPasswordController.text.length < 6) {
      _showSnackBar('Password must be at least 6 characters', Colors.red);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}auth/edit_profile.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'action': 'change_password',
          'user_id': currentUser?.id,
          'current_password': _currentPasswordController.text,
          'new_password': _newPasswordController.text,
        }),
      );

      final data = json.decode(response.body);

      if (data['success']) {
        _showSnackBar('Password changed successfully', Colors.green);
        _clearPasswordFields();
      } else {
        _showSnackBar(data['message'], Colors.red);
      }
    } catch (e) {
      _showSnackBar('Network error: $e', Colors.red);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _clearPasswordFields() {
    _currentPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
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
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : SingleChildScrollView(
                      child: Container(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Column(
                          children: [
                            // Logo
                            _buildProfileLogo(),
                            // Title
                            _buildTitleSection(),
                            // Profile Update Section
                            _buildProfileUpdateCard(),
                            const SizedBox(height: 24),
                            // Change Password Section
                            _buildChangePasswordCard(),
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

  Widget _buildProfileLogo() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: const Icon(Icons.edit, color: Colors.white, size: 80),
    );
  }

  Widget _buildTitleSection() {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: const Text(
        'Profile Settings',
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

  Widget _buildProfileUpdateCard() {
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
                'Update Profile',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Username Input
              _buildTextField(
                controller: _usernameController,
                hintText: 'Username',
                icon: Icons.person,
                isPassword: false,
              ),
              const SizedBox(height: 16),
              // Email Input
              _buildTextField(
                controller: _emailController,
                hintText: 'Email',
                icon: Icons.email,
                isPassword: false,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),
              // Update Profile Button
              _buildActionButton(
                text: 'Update Profile',
                color: Colors.green,
                onPressed: _updateProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChangePasswordCard() {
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
                'Change Password',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Current Password
              _buildPasswordField(
                controller: _currentPasswordController,
                hintText: 'Current Password',
                isCurrent: true,
              ),
              const SizedBox(height: 16),
              // New Password
              _buildPasswordField(
                controller: _newPasswordController,
                hintText: 'New Password',
                isCurrent: false,
              ),
              const SizedBox(height: 16),
              // Confirm Password
              _buildPasswordField(
                controller: _confirmPasswordController,
                hintText: 'Confirm New Password',
                isCurrent: false,
              ),
              const SizedBox(height: 24),
              // Change Password Button
              _buildActionButton(
                text: 'Change Password',
                color: Colors.blue,
                onPressed: _changePassword,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required bool isPassword,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          hintText: hintText,
          hintStyle: const TextStyle(color: Color(0xFFCCCCCC)),
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool isCurrent,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: isCurrent
            ? _obscureCurrentPassword
            : (hintText.contains('New')
                  ? _obscureNewPassword
                  : _obscureConfirmPassword),
        style: const TextStyle(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          hintText: hintText,
          hintStyle: const TextStyle(color: Color(0xFFCCCCCC)),
          border: InputBorder.none,
          prefixIcon: const Icon(Icons.lock, color: Colors.white, size: 20),
          suffixIcon: IconButton(
            icon: Icon(
              (isCurrent
                      ? _obscureCurrentPassword
                      : (hintText.contains('New')
                            ? _obscureNewPassword
                            : _obscureConfirmPassword))
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () {
              setState(() {
                if (isCurrent) {
                  _obscureCurrentPassword = !_obscureCurrentPassword;
                } else if (hintText.contains('New')) {
                  _obscureNewPassword = !_obscureNewPassword;
                } else {
                  _obscureConfirmPassword = !_obscureConfirmPassword;
                }
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 2),
          borderRadius: BorderRadius.circular(26),
          color: Colors.transparent,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
