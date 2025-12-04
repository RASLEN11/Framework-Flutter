import 'package:flutter/material.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Changed to match XML background
      body: Column(
        children: [
          // Top Bar with Back Button - Matches XML structure
          _buildTopBar(),
          // Main Content with ScrollView
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Title Section
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'Server News',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight:
                                FontWeight.w900, // Matches sans-serif-black
                            letterSpacing: 0.05,
                            fontFamily: 'sans-serif',
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Latest updates and announcements',
                          style: TextStyle(
                            color: const Color(0xFFB0B0B0),
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                // News Cards
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),
                        // PvP Server Card
                        _buildPvPServerCard(),
                        const SizedBox(height: 16),
                        // RP Server Card
                        _buildRPServerCard(),
                        const SizedBox(height: 16),
                        // More News Card
                        _buildMoreNewsCard(),
                        const SizedBox(height: 40), // Bottom spacer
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

  Widget _buildTopBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 64, left: 16, right: 16, bottom: 16),
      child: Row(
        children: [
          // Back Button - Matches XML structure with white border
          _buildBackButton(context),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.of(context).pop(),
          child: Container(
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
      ),
    );
  }

  Widget _buildPvPServerCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              '🚀 DS PvP GRAND OPENING! 🚀',
              style: TextStyle(
                color: const Color(0xFFFF6B35),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Time Info
            _buildInfoBox(
              icon: '⏰',
              text: 'TONIGHT 11 PM',
              iconColor: const Color(0xFFFF6B35),
            ),
            const SizedBox(height: 10),

            // Connection Info
            _buildInfoBox(
              icon: '🔗',
              text: 'connect dictatorsrp.com',
              iconColor: const Color(0xFF4CAF50),
            ),
            const SizedBox(height: 12),

            // Description
            Text(
              'Get ready for the ultimate PvP experience! Our new PvP server launches tonight with intense combat, exclusive rewards, and non-stop action. Prepare for battle!',
              style: const TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 13,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 12),

            // Status Badge
            _buildStatusBadge('🟢 COMING SOON'),
          ],
        ),
      ),
    );
  }

  Widget _buildRPServerCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              '🎭 DS RP SERVER LAUNCH 🎭',
              style: TextStyle(
                color: const Color(0xFF2196F3),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Date Info
            _buildInfoBox(
              icon: '📅',
              text: '27/10/2025 8 PM',
              iconColor: const Color(0xFF2196F3),
            ),
            const SizedBox(height: 10),

            // Connection Info
            _buildInfoBox(
              icon: '🔗',
              text: 'connect dictatorsrp.com',
              iconColor: const Color(0xFF2196F3),
            ),
            const SizedBox(height: 12),

            // Description
            Text(
              'Experience the ultimate roleplay adventure! Our new RP server launches with immersive gameplay, custom factions, and endless storytelling possibilities. Create your story today!',
              style: const TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 13,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 12),

            // Status Badge
            _buildStatusBadge('🟡 LAUNCHING SOON'),
          ],
        ),
      ),
    );
  }

  Widget _buildMoreNewsCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            // Handle more news tap
          },
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Icon
                Container(
                  width: 40,
                  height: 40,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.article,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                // Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'More News Coming Soon',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Stay tuned for more server updates and announcements',
                        style: const TextStyle(
                          color: Color(0xFFB0B0B0),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                // Arrow Icon
                const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBox({
    required String icon,
    required String text,
    required Color iconColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        children: [
          Text(icon, style: TextStyle(color: iconColor, fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Text(
        status,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
