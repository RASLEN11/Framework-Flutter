import 'package:flutter/material.dart';
import '../Widgets/PointsSystemDialog.dart';

class TronPage extends StatefulWidget {
  const TronPage({super.key});

  @override
  State<TronPage> createState() => _TronPageState();
}

class _TronPageState extends State<TronPage> {
  final List<bool> _expandedStates = List.generate(10, (index) => false);

  final List<Map<String, dynamic>> _crewData = [
    {
      'id': 'standings',
      'title': '🏆 Final Standings Overview',
      'color': Colors.transparent,
      'details':
          '1st Place - IMMORTAL: 111 points - 500 DT\n'
          '2nd Place - 167: 88 points - 300 DT\n'
          '3rd Place - BALLAS: 86 points - 200 DT\n'
          '4th Place - DIRTY BOYS: 49 points\n'
          '5th Place - LSPD: 21 points\n'
          '6th Place - VAGOS: 14 points\n'
          '7th Place - YIKES: 10 points\n'
          '8th Place - FAMILIES: 4 points\n'
          '9th Place - SWEEPERS: 1 point',
    },
    {
      'id': 'immortal',
      'title': '🥇 1st Place - IMMORTAL',
      'color': Colors.transparent,
      'details':
          '• Total Points: 111\n• Prize: 500 DT\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 7 points\nJ2 (Sep 21): 10 points\nJ3 (Sep 22): 5 points\n'
          'J4 (Sep 23): 10 points\nJ5 (Sep 24): 10 points\nJ6 (Sep 25): 10 points\n'
          'J7 (Sep 26): 7 points\nJ8 (Sep 28): 0 points\nJ9 (Sep 29): 10 points\n'
          'J10 (Sep 30): 10 points\nJ11 (Oct 2): 5 points\nJ12 (Oct 5): 7 points\n'
          'J13 (Oct 6): 3 points\nJ14 (Oct 8): 10 points\nJ15 (Oct 9): 7 points',
    },
    {
      'id': 'crew167',
      'title': '🥈 2nd Place - 167',
      'color': Colors.transparent,
      'details':
          '• Total Points: 88\n• Prize: 300 DT\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 5 points\nJ2 (Sep 21): 5 points\nJ3 (Sep 22): 10 points\n'
          'J4 (Sep 23): 5 points\nJ5 (Sep 24): 7 points\nJ6 (Sep 25): 7 points\n'
          'J7 (Sep 26): 5 points\nJ8 (Sep 28): 5 points\nJ9 (Sep 29): 7 points\n'
          'J10 (Sep 30): 5 points\nJ11 (Oct 2): 7 points\nJ12 (Oct 5): 3 points\n'
          'J13 (Oct 6): 7 points\nJ14 (Oct 8): 5 points\nJ15 (Oct 9): 5 points',
    },
    {
      'id': 'ballas',
      'title': '🥉 3rd Place - BALLAS',
      'color': Colors.transparent,
      'details':
          '• Total Points: 86\n• Prize: 200 DT\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 10 points\nJ2 (Sep 21): 7 points\nJ3 (Sep 22): 7 points\n'
          'J4 (Sep 23): 0 points\nJ5 (Sep 24): 3 points\nJ6 (Sep 25): 5 points\n'
          'J7 (Sep 26): 10 points\nJ8 (Sep 28): 2 points\nJ9 (Sep 29): 3 points\n'
          'J10 (Sep 30): 7 points\nJ11 (Oct 2): 5 points\nJ12 (Oct 5): 10 points\n'
          'J13 (Oct 6): 10 points\nJ14 (Oct 8): 7 points\nJ15 (Oct 9): 0 points',
    },
    {
      'id': 'dirtyBoys',
      'title': '4th Place - DIRTY BOYS',
      'color': Colors.transparent,
      'details':
          '• Total Points: 49\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 3 points\nJ2 (Sep 21): 3 points\nJ3 (Sep 22): 3 points\n'
          'J4 (Sep 23): 5 points\nJ5 (Sep 24): 5 points\nJ6 (Sep 25): 3 points\n'
          'J7 (Sep 26): 7 points\nJ8 (Sep 28): 2 points\nJ9 (Sep 29): 3 points\n'
          'J10 (Sep 30): 1 point\nJ11 (Oct 2): 0 points\nJ12 (Oct 5): 5 points\n'
          'J13 (Oct 6): 3 points\nJ14 (Oct 8): 3 points\nJ15 (Oct 9): 3 points',
    },
    {
      'id': 'lspd',
      'title': '5th Place - LSPD',
      'color': Colors.transparent,
      'details':
          '• Total Points: 21\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 0 points\nJ2 (Sep 21): 1 point\nJ3 (Sep 22): 2 points\n'
          'J4 (Sep 23): 2 points\nJ5 (Sep 24): 2 points\nJ6 (Sep 25): 2 points\n'
          'J7 (Sep 26): 1 point\nJ8 (Sep 28): 0 points\nJ9 (Sep 29): 0 points\n'
          'J10 (Sep 30): 1 point\nJ11 (Oct 2): 2 points\nJ12 (Oct 5): 2 points\n'
          'J13 (Oct 6): 2 points\nJ14 (Oct 8): 2 points\nJ15 (Oct 9): 2 points',
    },
    {
      'id': 'vagos',
      'title': '6th Place - VAGOS',
      'color': Colors.transparent,
      'details':
          '• Total Points: 14\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 0 points\nJ2 (Sep 21): 0 points\nJ3 (Sep 22): 0 points\n'
          'J4 (Sep 23): 0 points\nJ5 (Sep 24): 0 points\nJ6 (Sep 25): 0 points\n'
          'J7 (Sep 26): 0 points\nJ8 (Sep 28): 3 points\nJ9 (Sep 29): 5 points\n'
          'J10 (Sep 30): 2 points\nJ11 (Oct 2): 3 points\nJ12 (Oct 5): 1 point\n'
          'J13 (Oct 6): 0 points\nJ14 (Oct 8): 0 points\nJ15 (Oct 9): 0 points',
    },
    {
      'id': 'yikes',
      'title': '7th Place - YIKES',
      'color': Colors.transparent,
      'details':
          '• Total Points: 10\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 2 points\nJ2 (Sep 21): 2 points\nJ3 (Sep 22): 1 point\n'
          'J4 (Sep 23): 1 point\nJ5 (Sep 24): 0 points\nJ6 (Sep 25): 1 point\n'
          'J7 (Sep 26): 2 points\nJ8 (Sep 28): 1 point\nJ9 (Sep 29): 0 points\n'
          'J10 (Sep 30): 0 points\nJ11 (Oct 2): 0 points\nJ12 (Oct 5): 0 points\n'
          'J13 (Oct 6): 0 points\nJ14 (Oct 8): 0 points\nJ15 (Oct 9): 0 points',
    },
    {
      'id': 'families',
      'title': '8th Place - FAMILIES',
      'color': Colors.transparent,
      'details':
          '• Total Points: 4\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 0 points\nJ2 (Sep 21): 0 points\nJ3 (Sep 22): 0 points\n'
          'J4 (Sep 23): 0 points\nJ5 (Sep 24): 1 point\nJ6 (Sep 25): 0 points\n'
          'J7 (Sep 26): 0 points\nJ8 (Sep 28): 0 points\nJ9 (Sep 29): 1 point\n'
          'J10 (Sep 30): 0 points\nJ11 (Oct 2): 0 points\nJ12 (Oct 5): 0 points\n'
          'J13 (Oct 6): 0 points\nJ14 (Oct 8): 1 point\nJ15 (Oct 9): 1 point',
    },
    {
      'id': 'sweepers',
      'title': '9th Place - SWEEPERS',
      'color': Colors.transparent,
      'details':
          '• Total Points: 1\n\n'
          'Journey Points Breakdown:\n'
          'J1 (Sep 20): 1 point\nJ2 (Sep 21): 0 points\nJ3 (Sep 22): 0 points\n'
          'J4 (Sep 23): 0 points\nJ5 (Sep 24): 0 points\nJ6 (Sep 25): 0 points\n'
          'J7 (Sep 26): 0 points\nJ8 (Sep 28): 0 points\nJ9 (Sep 29): 0 points\n'
          'J10 (Sep 30): 0 points\nJ11 (Oct 2): 0 points\nJ12 (Oct 5): 0 points\n'
          'J13 (Oct 6): 0 points\nJ14 (Oct 8): 0 points\nJ15 (Oct 9): 0 points',
    },
  ];

  void _showPointsSystemDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const PointsSystemDialog();
      },
    );
  }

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
                          'Tron Tournament',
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
                          'Final Results & Standings',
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
                // Tournament Cards
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),
                        ..._crewData.asMap().entries.map((entry) {
                          final index = entry.key;
                          final crew = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _buildCrewCard(
                              index: index,
                              title: crew['title'],
                              details: crew['details'],
                            ),
                          );
                        }).toList(),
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
          // Points System Button - Consistent styling
          _buildPointsSystemButton(),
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

  Widget _buildPointsSystemButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _showPointsSystemDialog,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('📊', style: TextStyle(fontSize: 16)),
                SizedBox(width: 6),
                Text(
                  'Points System',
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

  Widget _buildCrewCard({
    required int index,
    required String title,
    required String details,
  }) {
    final isExpanded = _expandedStates[index];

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
              _expandedStates[index] = !_expandedStates[index];
            });
          },
          child: Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with title - Consistent with other pages
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // Content - Shows full details when expanded
                if (isExpanded) ...[
                  Text(
                    details,
                    style: const TextStyle(
                      color: Color(0xFFB0B0B0),
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Expand/Collapse Badge - Consistent with other pages
                _buildExpandBadge(isExpanded),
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
}
