// lib/Pages/Home/faq_page.dart
import 'package:flutter/material.dart';

class FAQPage extends StatefulWidget {
  const FAQPage({super.key});

  @override
  State<FAQPage> createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  final List<bool> _isExpanded = List.generate(4, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Top Bar with Back Button - Consistent with NewsPage
          _buildTopBar(),
          // Main Content with ScrollView
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Title Section - Consistent with NewsPage
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'Frequently Asked Questions',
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
                          'Find answers to common questions',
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
                // FAQ Items
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),
                        // FAQ Item 1
                        _buildFAQItem(
                          0,
                          'How can I join the server?',
                          'Thank you for reaching out to us regarding your interest in joining our GTA RP server. We appreciate your enthusiasm for our community.\n\nTo apply for whitelist access:\n\n1. Create an account on this website register\n2. Start with answering this form of RP knowledge Whitelist Application\n3. Check your email inbox for the result of your application\n4. Go through an interview with one of our Staff members\n5. If accepted, you\'re welcome to join and play with us in our GTA RP server',
                        ),
                        const SizedBox(height: 16),
                        // FAQ Item 2
                        _buildFAQItem(
                          1,
                          'What kind of RP can I experience in this server?',
                          'Immerse yourself in a dynamic role-playing experience unlike any other.\n\nWhether you\'re a hardened criminal with multiple factions, doctor, lawyer, judge, a law-abiding citizen, a dedicated law enforcement officer, an FBI agent, a business owner or even join a team of racers and car lovers, there\'s a place for you in our community. Engage in intense interactions with other players, build relationships, and make impactful decisions that shape the narrative of Los Santos.\n\nWith a dedicated team of moderators ensuring fairness and immersion, you\'ll find yourself fully immersed in a vibrant world filled with endless possibilities.\n\nJoin us today and embark on an unforgettable journey in GTA RP.',
                        ),
                        const SizedBox(height: 16),
                        // FAQ Item 3
                        _buildFAQItem(
                          2,
                          'What kind of premium content can I get in game?',
                          'In-game premium content can elevate your GTA RP experience by providing exclusive features and perks that enhance gameplay. Here are some examples of premium content you may find on our server:\n\n• Custom Vehicles: Gain access to a wider selection of vehicles, including exclusive models and customized designs not available to regular players.\n\n• Unique Properties: Own luxury apartments, lavish mansions, or high-end businesses that offer special amenities and serve as lucrative sources of income.\n\n• Special Items: Unlock rare stylish clothing options, or custom accessories that set you apart from other players.',
                        ),
                        const SizedBox(height: 16),
                        // FAQ Item 4
                        _buildFAQItem(
                          3,
                          'How can I become a staff member?',
                          '• Familiarize Yourself with the Server: spend some time on the server getting to know the rules the community and the style of roleplay they engage in. Understand the server lore if applicable and the expectations for players.\n\n• Participate Actively: Engage with the community by participating in roleplay scenarios interacting with other players and contributing positively to the server atmosphere.\n\n• Follow the Rules: Demonstrate that you understand and adhere to the server rules consistently this includes both in-character (IC) and out-of-character (OOC) behavior staff members are expected to be role models for the community.\n\n• Build Trust: Show that you can handle responsibilities maturely and impartially being trustworthy and dependable is crucial for staff members as they often deal with sensitive issues and confidential information.\n\n• Apply for a Staff Position: Many servers have a formal application process for staff positions keep an eye out for announcements or postings about staff openings and submit an application if you\'re interested make sure to highlight your relevant experience skills and enthusiasm for contributing to the community. Remember becoming a staff member is often a significant commitment so be sure you\'re prepared to dedicate the time and effort required to fulfill your responsibilities effectively.',
                        ),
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
          // Back Button - Consistent with NewsPage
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

  Widget _buildFAQItem(int index, String question, String answer) {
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
                // Question - Consistent with NewsPage card headers
                Text(
                  question,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // Answer - Shows full answer when expanded
                if (_isExpanded[index]) ...[
                  Text(
                    answer,
                    style: const TextStyle(
                      color: Color(0xFFB0B0B0),
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Status-like badge for expand/collapse hint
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
}
