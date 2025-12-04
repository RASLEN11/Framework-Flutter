import 'package:flutter/material.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  final List<bool> _isExpanded = List.generate(4, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Top Bar with Back Button - Consistent with other pages
          _buildTopBar(),
          // Main Content with ScrollView
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Title Section - Consistent with other pages
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'Server Events',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.05,
                            fontFamily: 'sans-serif',
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Upcoming and past server events',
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
                // Upcoming Events Section
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),
                        // Upcoming Events Title
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '🎉 Upcoming Events',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Event Cards
                        _buildEventCard(
                          0,
                          'Season 6.0 Launch Event',
                          '📅 Date: 27/10/2025\n\nJoin us for the grand launch of Season 6.0 with special events, giveaways, and new features! Experience the latest updates and be part of our growing community.',
                          '''📅 Date: 27/10/2025\n\nJoin us for the grand launch of Season 6.0 with:\n• Special events\n• Exclusive giveaways\n• New features\n• Live DJ performance\n• Fireworks show\n\nLocation: City Center\nRequirements: Level 10+''',
                        ),
                        const SizedBox(height: 16),
                        _buildEventCard(
                          1,
                          '🚗 Weekly Car Meet',
                          '⏰ Every Saturday 20:00 Server Time\n\nShow off your best vehicles and compete for prizes! Join our weekly car meet to display your custom rides, participate in show competitions, and win exclusive rewards.',
                          '''⏰ Every Saturday 20:00 Server Time\n\nActivities:\n• Car show competition\n• Drag racing\n• Drift challenges\n• Best modified vehicle contest\n\nPrizes:\n• 1st Place: \$50,000 + Custom Paint Job\n• 2nd Place: \$25,000\n• 3rd Place: \$10,000\n\nLocation: LS Car Meet\nRules: No weapons, friendly environment''',
                        ),
                        const SizedBox(height: 16),
                        _buildEventCard(
                          2,
                          '💫 Tron Event - Sandy Shores',
                          '📍 Every Sandy Shores Session\n\nExperience the futuristic Tron-themed races and light cycle battles in the desert! Compete in high-speed races, neon-lit battles, and win exclusive Tron-themed rewards.',
                          '''📍 Every Sandy Shores Session\n\nExperience includes:\n• Tron light cycle races\n• Neon vehicle customization\n• Futuristic arena battles\n• Glow-in-the-dark events\n\nFeatures:\n• Special Tron-themed vehicles\n• Neon outfits available\n• Electronic music atmosphere\n• Team-based competitions\n\nLocation: Sandy Shores Airfield\nNote: Special vehicles provided for the event''',
                        ),
                        const SizedBox(height: 16),
                        _buildEventCard(
                          3,
                          '⚔️ Turf War Wednesday',
                          '⏰ Every Wednesday 19:00 Server Time\n\nGang territories up for grabs! Fight for control and establish your dominance across Los Santos. Strategic battles, territory control, and massive rewards await!',
                          '''⏰ Every Wednesday 19:00 Server Time\n\nTerritory Control:\n• Gang territories up for grabs\n• Strategic control points\n• Resource management\n• Base defense/attack\n\nRewards:\n• Controlling gang gets daily income\n• Special weapons access\n• Exclusive clothing items\n• Respect points\n\nRules:\n• Maximum 8 players per gang\n• No RPGs or explosives\n• 30-minute time limit per battle\n• Police will monitor but not interfere''',
                        ),
                        const SizedBox(height: 32),
                        // Past Events Section
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '📅 Past Events',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Past Events Card
                        _buildPastEventsCard(),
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
          // Back Button - Consistent with other pages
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

  Widget _buildEventCard(
    int index,
    String title,
    String shortText,
    String expandedText,
  ) {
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
            setState(() {
              _isExpanded[index] = !_isExpanded[index];
            });
          },
          child: Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title - Consistent with other pages
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // Content - Shows full content when expanded, short text when collapsed
                Text(
                  _isExpanded[index] ? expandedText : shortText,
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 13,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 12),

                // Expand/Collapse Badge - Consistent with other pages
                _buildExpandBadge(_isExpanded[index]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandBadge(bool isExpanded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isExpanded ? Icons.expand_less : Icons.expand_more,
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            isExpanded ? 'TAP TO COLLAPSE' : 'TAP TO EXPAND',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPastEventsCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Past Event Items
            _buildPastEventItem('🏆 Season 5.0 Finale Tournament'),
            const SizedBox(height: 12),
            _buildPastEventItem('🎃 Halloween Special Event 2024'),
            const SizedBox(height: 12),
            _buildPastEventItem('🏁 Summer Racing Championship'),
            const SizedBox(height: 12),

            // View More Badge
            _buildViewMoreBadge(),
          ],
        ),
      ),
    );
  }

  Widget _buildPastEventItem(String eventName) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        eventName,
        style: const TextStyle(
          color: Color(0xFFB0B0B0),
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildViewMoreBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.history, color: Colors.white, size: 16),
          const SizedBox(width: 4),
          Text(
            'VIEW MORE PAST EVENTS',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
