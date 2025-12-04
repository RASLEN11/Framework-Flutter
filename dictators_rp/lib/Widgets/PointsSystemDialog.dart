import 'package:flutter/material.dart';

class PointsSystemDialog extends StatelessWidget {
  const PointsSystemDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.white, width: 2),
      ),
      child: Container(
        margin: const EdgeInsets.all(14),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white, width: 2),
        ),
        constraints: const BoxConstraints(maxHeight: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title - Consistent with other pages
            const Center(
              child: Text(
                '🎯 Journey Points System',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Content
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // How Points Work Section
                    const Text(
                      'How Points Work',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Points are awarded based on your crew\'s final ranking in each journey. The higher your crew places, the more points you earn towards the overall tournament standing.',
                      style: TextStyle(
                        color: Color(0xFFB0B0B0),
                        fontSize: 13,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Note Section - Updated styling
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('💡', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Only the top 6 crews in each journey receive points. All points accumulate throughout the tournament to determine the final winners.',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                height: 1.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Point Distribution Section
                    const Text(
                      'Point Distribution',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Points Grid - Updated styling
                    _buildPointsGrid(),
                    const SizedBox(height: 16),

                    // Tournament Stats Section - Updated styling
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '📊 Tournament Stats',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '• 15 Journeys • Sep 20 - Oct 9 • 9 Teams',
                            style: TextStyle(
                              color: Color(0xFFB0B0B0),
                              fontSize: 13,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Pro Tip Section - Updated styling
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('💎', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Consistency is key! Even if you don\'t win every journey, consistently placing in the top 6 will help you climb the overall leaderboard.',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontStyle: FontStyle.italic,
                                height: 1.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPointsGrid() {
    final List<Map<String, dynamic>> pointsData = [
      {
        'emoji': '🥇',
        'place': 'Top 1:',
        'points': '10 points',
        'color': Colors.white,
      },
      {
        'emoji': '🥈',
        'place': 'Top 2:',
        'points': '7 points',
        'color': Colors.white,
      },
      {
        'emoji': '🥉',
        'place': 'Top 3:',
        'points': '5 points',
        'color': Colors.white,
      },
      {
        'emoji': '4️⃣',
        'place': '4th Place:',
        'points': '3 points',
        'color': Colors.white,
      },
      {
        'emoji': '5️⃣',
        'place': '5th Place:',
        'points': '2 points',
        'color': Colors.white,
      },
      {
        'emoji': '6️⃣',
        'place': '6th Place:',
        'points': '1 point',
        'color': Colors.white,
      },
    ];

    return Column(
      children: pointsData.map((data) {
        final String emoji = data['emoji'] as String;
        final String place = data['place'] as String;
        final String points = data['points'] as String;
        final Color color = data['color'] as Color;

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white, width: 1),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    place,
                    style: TextStyle(
                      color: color,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  points,
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
