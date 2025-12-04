import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:audioplayers/audioplayers.dart';
import '../Widgets/BottomNavigation.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isMusicPlaying = false;
  late AudioPlayer audioPlayer;
  int _currentNavPosition = 0; // Home position

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    _setupAudioPlayer();
  }

  void _setupAudioPlayer() {
    audioPlayer.onPlayerStateChanged.listen((PlayerState state) {
      setState(() {
        isMusicPlaying = state == PlayerState.playing;
      });
    });

    audioPlayer.onPlayerComplete.listen((event) {
      setState(() {
        isMusicPlaying = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Music finished'),
          duration: Duration(seconds: 2),
        ),
      );
    });
  }

  void _onItemSelected(int index) {
    setState(() {
      _currentNavPosition = index;
    });

    // Handle navigation based on the selected index
    switch (index) {
      case 0: // Home
        // Already on home page, do nothing
        break;
      case 1: // App
        Navigator.pushNamed(context, '/app');
        break;
      case 2: // Store
        Navigator.pushNamed(context, '/store');
        break;
      case 3: // Account
        Navigator.pushNamed(context, '/account');
        break;
    }
  }

  // Navigation methods for feature cards
  void _navigateToRules() {
    Navigator.pushNamed(context, '/rules');
  }

  void _navigateToEvents() {
    Navigator.pushNamed(context, '/events');
  }

  void _navigateToNews() {
    Navigator.pushNamed(context, '/news');
  }

  void _navigateToTron() {
    Navigator.pushNamed(context, '/tron');
  }

  void _navigateToFAQ() {
    Navigator.pushNamed(context, '/faq');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed Header - Transparent background
            _buildHeader(),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    children: [
                      // Season Plan Section
                      _buildSeasonPlanSection(),
                      const SizedBox(height: 16),
                      // Community Stats Section
                      _buildCommunityStatsSection(),
                      const SizedBox(height: 16),
                      // FAQ Section
                      _buildFaqSection(),
                      const SizedBox(height: 32),
                      // Features Section
                      _buildFeaturesSection(),
                      const SizedBox(height: 40), // Bottom spacer
                    ],
                  ),
                ),
              ),
            ),
            // Bottom Navigation using the custom widget - Transparent background
            BottomNavigation(
              currentPosition: _currentNavPosition,
              onItemSelected: _onItemSelected,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 74,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(color: Colors.transparent),
      child: Row(
        children: [
          // Logo
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: Image.asset(
              'assets/images/ds_logo.png',
              fit: BoxFit.cover,
              width: 40,
              height: 40,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.games_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          // Header Text
          const Expanded(
            child: Text(
              'DS RolePlay',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // Music Button
          GestureDetector(
            onTap: _toggleMusic,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(20),
                color: Colors.transparent,
              ),
              child: Icon(
                isMusicPlaying ? Icons.stop : Icons.play_arrow,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeasonPlanSection() {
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
          height: 650,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 2),
            image: const DecorationImage(
              image: AssetImage('assets/images/season_background.png'),
              fit: BoxFit.cover,
            ),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3),
              // Season Description
              const Text(
                'Get ready for another exciting journey. The countdown for Season 6.0 begins now! With the new season of our GTA roleplay server, DICTATORS, just around the corner, we want to let you know that we are open to hear your suggestions and feedback.',
                style: TextStyle(
                  color: Color(0xFFE0E0E0),
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Watch Trailer Button
              GestureDetector(
                onTap: () => _openYoutubeVideo(
                  'https://youtu.be/xGGl9mWuKPc?si=jQ-BCLGzhrMHvvCx',
                ),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.transparent,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Watch Trailer',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.play_arrow, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCommunityStatsSection() {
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '16,000+',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Join our growing community of 16k+ who have joined us',
                style: TextStyle(
                  color: Color(0xFFB0B0B0),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Image.asset(
                    'assets/images/discord.png',
                    width: 20,
                    height: 20,
                    color: Colors.white,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.chat,
                        color: Colors.white,
                        size: 20,
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Members in our Discord Server',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () =>
                    _openDiscordInvite('https://discord.com/invite/dictators'),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.transparent,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: const Text(
                    'Join our Community',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFaqSection() {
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '❓ Frequently Asked Questions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Here are some of the most frequently asked questions we receive.',
                style: TextStyle(
                  color: Color(0xFFB0B0B0),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              // FAQ Items
              _buildFaqItem('How can I join the server?'),
              _buildFaqItem('What kind of RP can I experience in this server?'),
              _buildFaqItem('What kind of premium content can I get in game?'),
              _buildFaqItem('How can I become a staff member?'),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: _navigateToFAQ,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.transparent,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: const Text(
                    'View All FAQs',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFaqItem(String question) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        '• $question',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 500),
      margin: const EdgeInsets.symmetric(horizontal: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '✨ Features',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          // Feature Cards Grid
          Column(
            children: [
              // Row 1
              Row(
                children: [
                  Expanded(
                    child: _buildFeatureCard(
                      icon: Icons.gavel,
                      title: 'Rules',
                      onTap: _navigateToRules,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildFeatureCard(
                      icon: Icons.event,
                      title: 'Events',
                      onTap: _navigateToEvents,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Row 2
              Row(
                children: [
                  Expanded(
                    child: _buildFeatureCard(
                      icon: Icons.article,
                      title: 'News',
                      onTap: _navigateToNews,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildFeatureCard(
                      icon: Icons.rocket,
                      title: 'Tron',
                      onTap: _navigateToTron,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        color: Colors.transparent,
        child: Container(
          height: 110,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 36),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _toggleMusic() async {
    try {
      if (isMusicPlaying) {
        await audioPlayer.pause();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Music paused'),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        await audioPlayer.play(AssetSource('music/Music.mp3'));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Playing music...'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to ${isMusicPlaying ? 'pause' : 'play'} music'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _openYoutubeVideo(String url) async {
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cannot open YouTube video'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error opening YouTube'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _openDiscordInvite(String url) async {
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cannot open Discord invite'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error opening Discord'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
}
