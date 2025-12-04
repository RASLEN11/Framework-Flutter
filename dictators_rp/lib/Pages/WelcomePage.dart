import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'homePage.dart'; // Import the HomePage

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  // App version info
  final String appVersion = '1.0.0';
  final String buildType = 'Beta';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.only(bottom: 40),
                child: Column(
                  children: [
                    // Beta Version Badge
                    _buildVersionBadge(),
                    // Title
                    _buildTitleSection(),
                    const SizedBox(height: 40),
                    // Logo
                    _buildLogo(),
                    const SizedBox(height: 32),
                    // Server Info Card
                    _buildServerInfoCard(),
                    const SizedBox(height: 32),
                    // Get Started Button
                    _buildGetStartedButton(),
                    const SizedBox(height: 32),
                    // Powered By Section
                    _buildPoweredBySection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVersionBadge() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$buildType v$appVersion',
            style: const TextStyle(
              color: Colors.orange,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.bug_report, color: Colors.orange, size: 14),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      margin: const EdgeInsets.only(
        top: 100,
      ), // Reduced margin to accommodate version badge
      child: Column(
        children: [
          const Text(
            'DICTATORS RolePlay',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.05,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: const Text(
              'Your Ultimate Dictatorship Experience',
              style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 240, maxHeight: 240),
      margin: const EdgeInsets.symmetric(horizontal: 40),
      child: AspectRatio(
        aspectRatio: 1,
        child: Image.asset(
          'assets/images/ds_logo.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.games_rounded,
                color: Colors.white,
                size: 80,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildServerInfoCard() {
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
                '🎮 Join Our Regime',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Experience ultimate power and control',
                style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              // Social Media Links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialMediaCard(
                    Icons.photo_camera, // Instagram icon
                    () => _openSocialMedia(
                      'instagram',
                      'dictators_official?igshid=YmMyMTA2M2Y=',
                    ),
                    'Instagram',
                  ),
                  const SizedBox(width: 16),
                  _buildSocialMediaCard(
                    Icons.play_circle_fill, // YouTube icon
                    () => _openSocialMedia('youtube', '@dictatorse-sports7762'),
                    'YouTube',
                  ),
                  const SizedBox(width: 16),
                  _buildSocialMediaCard(
                    Icons.tiktok, // TikTok icon
                    () => _openSocialMedia(
                      'tiktok',
                      '@dictatorsroleplay?_t=8o1xJ4IIabm&_r=1',
                    ),
                    'TikTok',
                  ),
                  const SizedBox(width: 16),
                  _buildSocialMediaCard(
                    Icons.discord, // Discord icon
                    () => _openSocialMedia('discord', 'dictators'),
                    'Discord',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialMediaCard(
    IconData icon,
    VoidCallback onTap,
    String tooltip,
  ) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Colors.transparent, width: 0),
            ),
            color: Colors.transparent,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.transparent,
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGetStartedButton() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.symmetric(horizontal: 36),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {
            // Navigate to HomePage when pressed
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          },
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
              side: const BorderSide(color: Colors.white, width: 2),
            ),
            color: Colors.transparent,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: Colors.white, width: 2),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A1A1A), Color(0xFF2A2A2A)],
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Get Started',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPoweredBySection() {
    return Container(
      margin: const EdgeInsets.only(top: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Powered By ',
            style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 12),
          ),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => _openInstagramProfile('raslen.11'),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Colors.transparent, width: 0),
                ),
                color: Colors.transparent,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [
                        Colors.purple.withOpacity(0.3),
                        Colors.orange.withOpacity(0.3),
                      ],
                    ),
                  ),
                  child: const Text(
                    'RASLEN11',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openInstagramProfile(String username) async {
    final url = 'https://www.instagram.com/$username';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      _showSnackBar('Could not launch Instagram');
    }
  }

  Future<void> _openSocialMedia(String platform, String link) async {
    String url;

    switch (platform.toLowerCase()) {
      case 'instagram':
        url = 'https://www.instagram.com/$link';
        break;
      case 'youtube':
        url = 'https://www.youtube.com/$link';
        break;
      case 'tiktok':
        url = 'https://www.tiktok.com/$link';
        break;
      case 'discord':
        url = 'https://discord.gg/$link';
        break;
      default:
        return;
    }

    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      _showSnackBar('Could not launch $platform');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }
}
