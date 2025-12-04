// lib/Applications/WhitelistApplicationPage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class WhitelistApplicationPage extends StatefulWidget {
  const WhitelistApplicationPage({super.key});

  @override
  State<WhitelistApplicationPage> createState() =>
      _WhitelistApplicationPageState();
}

class _WhitelistApplicationPageState extends State<WhitelistApplicationPage> {
  bool _isSubmitting = false;

  // Controllers for all fields
  final TextEditingController _realFileNameController = TextEditingController();
  final TextEditingController _realLifeAgeController = TextEditingController();
  final TextEditingController _discordIdController = TextEditingController();
  final TextEditingController _characterNameController =
      TextEditingController();
  final TextEditingController _characterOriginsController =
      TextEditingController();
  final TextEditingController _characterTypeController =
      TextEditingController();
  final TextEditingController _definitionRoippleyController =
      TextEditingController();
  final TextEditingController _freeInfoExamplesController =
      TextEditingController();
  final TextEditingController _newLifeRuleController = TextEditingController();
  final TextEditingController _newHostagesController = TextEditingController();
  final TextEditingController _characterBackstoryController =
      TextEditingController();
  final TextEditingController _objectivesController = TextEditingController();
  final TextEditingController _scenarioExperienceController =
      TextEditingController();
  final TextEditingController _sceneWrongUseController =
      TextEditingController();
  final TextEditingController _sceneForceIpController = TextEditingController();
  final TextEditingController _sceneClearShotController =
      TextEditingController();
  final TextEditingController _sceneRobberyEscapeController =
      TextEditingController();

  bool _showAlert = false;
  String _alertMessage = '';

  void _showAlertMessage(String message) {
    setState(() {
      _showAlert = true;
      _alertMessage = message;
    });

    // Hide alert after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _showAlert = false;
        });
      }
    });
  }

  bool _validateForm() {
    final List<Map<String, dynamic>> requiredFields = [
      {'controller': _realFileNameController, 'field': 'Real File Name'},
      {'controller': _realLifeAgeController, 'field': 'Real Life Age'},
      {'controller': _discordIdController, 'field': 'Discord ID'},
      {'controller': _characterNameController, 'field': 'Character Name'},
      {'controller': _characterOriginsController, 'field': 'Character Origins'},
      {'controller': _characterTypeController, 'field': 'Character Type'},
      {
        'controller': _definitionRoippleyController,
        'field': 'Definition of Roippley',
      },
      {
        'controller': _freeInfoExamplesController,
        'field': 'Free Info Examples',
      },
      {'controller': _newLifeRuleController, 'field': 'New Life Rule'},
      {'controller': _newHostagesController, 'field': 'New Hostages'},
      {
        'controller': _characterBackstoryController,
        'field': 'Character Backstory',
      },
      {'controller': _objectivesController, 'field': 'Objectives'},
      {
        'controller': _scenarioExperienceController,
        'field': 'Scenario Experience',
      },
      {'controller': _sceneWrongUseController, 'field': 'Scene Wrong Use'},
      {'controller': _sceneForceIpController, 'field': 'Scene Force IP'},
      {'controller': _sceneClearShotController, 'field': 'Scene Clear Shot'},
      {
        'controller': _sceneRobberyEscapeController,
        'field': 'Scene Robbery Escape',
      },
    ];

    for (var field in requiredFields) {
      if (field['controller'].text.isEmpty) {
        _showAlertMessage('Please fill: ${field['field']}');
        return false;
      }
    }

    final age = int.tryParse(_realLifeAgeController.text);
    if (age == null || age < 18) {
      _showAlertMessage('You must be at least 18 years old');
      return false;
    }

    return true;
  }

  Future<void> _submitApplication() async {
    if (currentUser == null) {
      _showAlertMessage('You must be logged in to submit an application');
      return;
    }

    if (!_validateForm()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}applications/whitelist_api.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'user_id': currentUser!.id,
          // Page 1 data
          'real_file_name': _realFileNameController.text,
          'real_life_age': int.parse(_realLifeAgeController.text),
          'discord_id': _discordIdController.text,
          'character_name': _characterNameController.text,
          'character_origins': _characterOriginsController.text,
          'character_type': _characterTypeController.text,
          'definition_roippley': _definitionRoippleyController.text,
          'free_info_examples': _freeInfoExamplesController.text,
          'new_life_rule': _newLifeRuleController.text,
          // Page 2 data
          'new_hostages': _newHostagesController.text,
          'character_backstory': _characterBackstoryController.text,
          'objectives': _objectivesController.text,
          'scenario_experience': _scenarioExperienceController.text,
          // Page 3 data
          'scene_wrong_use': _sceneWrongUseController.text,
          'scene_force_ip': _sceneForceIpController.text,
          'scene_clear_shot': _sceneClearShotController.text,
          'scene_robbery_escape': _sceneRobberyEscapeController.text,
        }),
      );

      final result = json.decode(response.body);

      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Application submitted successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
        Navigator.pop(context);
      } else {
        _showAlertMessage('Error: ${result['message']}');
      }
    } catch (e) {
      _showAlertMessage('Network error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Header
          _buildHeader(),
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        if (_showAlert) _buildAlertCard(),
                        const SizedBox(height: 16),

                        // Main Application Container
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          constraints: const BoxConstraints(maxWidth: 500),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 24),

                              // Application Title
                              _buildApplicationTitle(),
                              const SizedBox(height: 16),

                              // Application Form Content
                              _buildApplicationForm(),

                              const SizedBox(height: 24),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Submit Button
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          constraints: const BoxConstraints(maxWidth: 500),
                          child: _buildSubmitButton(),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),

                // Loading Overlay
                if (_isSubmitting)
                  Container(
                    color: Colors.black.withOpacity(0.7),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Submitting Application...',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 60, left: 16, right: 16, bottom: 16),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(18),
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
          // Title
          const Expanded(
            child: Text(
              'Whitelist Application',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Spacer(),
          // User Info
          if (currentUser != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                currentUser!.username,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAlertCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF6E6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE65100), width: 2),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Color(0xFFE65100), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _alertMessage,
              style: const TextStyle(
                color: Color(0xFFE65100),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationTitle() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Icon(Icons.verified_user, color: Colors.orange, size: 50),
          SizedBox(height: 8),
          Text(
            'Whitelist Application',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Join our community and experience immersive roleplay. Be creative and provide detailed answers.',
            style: TextStyle(color: Color(0xFFB0B0B0), fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationForm() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section 1: Personal Information
          _buildSectionHeader('👤 Personal Information'),
          _buildQuestion(
            'Real file name:',
            'Type here...',
            _realFileNameController,
          ),
          _buildQuestion(
            'Real Life Age (must be 18+):',
            '18',
            _realLifeAgeController,
            isNumber: true,
          ),
          _buildQuestion(
            'Discord ID:',
            'Ex.: 108462746272',
            _discordIdController,
            isNumber: true,
          ),

          // Section 2: Character Information
          _buildSectionHeader('🎭 Character Information'),
          _buildQuestion(
            'Character\'s name (NO Troll or Arabic Names):',
            'NO troll names',
            _characterNameController,
          ),
          _buildQuestion(
            'Character\'s Origins:',
            'Type here...',
            _characterOriginsController,
          ),
          _buildQuestion(
            'Character\'s Type + reason of the choice:',
            'Type here...',
            _characterTypeController,
          ),
          _buildLargeQuestion(
            'Character\'s backstory:',
            'Be creative...',
            _characterBackstoryController,
            height: 120,
          ),

          // Section 3: Server Knowledge
          _buildSectionHeader('📚 Server Knowledge'),
          _buildQuestion(
            'What is your definition of Roippley?',
            'Type here...',
            _definitionRoippleyController,
          ),
          _buildQuestion(
            '2 Examples of free info:',
            'Type here...',
            _freeInfoExamplesController,
          ),
          _buildQuestion(
            'We Have NewLife Rule in Dictators Roippley 7:',
            'Type here...',
            _newLifeRuleController,
          ),
          _buildQuestion(
            'New Hostages in Extra Large Robbery?',
            'Type here...',
            _newHostagesController,
          ),

          // Section 4: Objectives & Experience
          _buildSectionHeader('🎯 Objectives & Experience'),
          _buildLargeQuestion(
            'Your Objectives:',
            'Be creative...',
            _objectivesController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Describe a scenario that you have experienced or that you\'re willing to experience:',
            'Type here...',
            _scenarioExperienceController,
            height: 100,
          ),

          // Section 5: Scene Creation
          _buildSectionHeader('🎬 Scene Creation Tests'),
          _buildLargeQuestion(
            'Create a Scene with Inils (Wrong use of do me / Win IP / Coherence IP / Contact Storing):',
            'Type here...',
            _sceneWrongUseController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Create a Scene with Inils (Force IP / Use Rule/ Poor Quality):',
            'Type here...',
            _sceneForceIpController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Create a scene with Inils (Clear Shot / free info / Power gaming):',
            'Type here...',
            _sceneClearShotController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Create a Extra Large Robbery scene with escape plan (From the beginning to the end and be creative):',
            'Type here...',
            _sceneRobberyEscapeController,
            height: 120,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 16, bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange, width: 1),
        color: Colors.orange.withOpacity(0.1),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.orange,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildQuestion(
    String question,
    String hint,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFF888888)),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildLargeQuestion(
    String question,
    String hint,
    TextEditingController controller, {
    double height = 100,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: height,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFF888888)),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.orange, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _isSubmitting ? null : _submitApplication,
          borderRadius: BorderRadius.circular(23),
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isSubmitting)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                else
                  const Icon(
                    Icons.verified_user,
                    color: Colors.orange,
                    size: 20,
                  ),
                const SizedBox(width: 12),
                Text(
                  _isSubmitting
                      ? 'Submitting...'
                      : 'Submit Whitelist Application',
                  style: const TextStyle(
                    color: Colors.orange,
                    fontSize: 16,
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

  @override
  void dispose() {
    // Dispose all controllers
    _realFileNameController.dispose();
    _realLifeAgeController.dispose();
    _discordIdController.dispose();
    _characterNameController.dispose();
    _characterOriginsController.dispose();
    _characterTypeController.dispose();
    _definitionRoippleyController.dispose();
    _freeInfoExamplesController.dispose();
    _newLifeRuleController.dispose();
    _newHostagesController.dispose();
    _characterBackstoryController.dispose();
    _objectivesController.dispose();
    _scenarioExperienceController.dispose();
    _sceneWrongUseController.dispose();
    _sceneForceIpController.dispose();
    _sceneClearShotController.dispose();
    _sceneRobberyEscapeController.dispose();
    super.dispose();
  }
}
