// lib/Applications/PoliceApplicationPage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PoliceApplicationPage extends StatefulWidget {
  const PoliceApplicationPage({super.key});

  @override
  State<PoliceApplicationPage> createState() => _PoliceApplicationPageState();
}

class _PoliceApplicationPageState extends State<PoliceApplicationPage> {
  bool _isSubmitting = false;

  // Controllers for all fields
  final TextEditingController _discordNameController = TextEditingController();
  final TextEditingController _discordIdController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _characterInfoController =
      TextEditingController();
  final TextEditingController _backstoryController = TextEditingController();
  final TextEditingController _policeReasonController = TextEditingController();
  final TextEditingController _situation1Controller = TextEditingController();
  final TextEditingController _situation2Controller = TextEditingController();
  final TextEditingController _arrestController = TextEditingController();
  final TextEditingController _alternativeActionController =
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
      {'controller': _discordNameController, 'field': 'Discord Name'},
      {'controller': _discordIdController, 'field': 'Discord ID'},
      {'controller': _ageController, 'field': 'Age'},
      {
        'controller': _characterInfoController,
        'field': 'Character Information',
      },
      {'controller': _backstoryController, 'field': 'Character Backstory'},
      {'controller': _policeReasonController, 'field': 'Police Reason'},
      {'controller': _situation1Controller, 'field': 'Situation 1'},
      {'controller': _situation2Controller, 'field': 'Situation 2'},
      {'controller': _arrestController, 'field': 'Arrest Decision'},
      {
        'controller': _alternativeActionController,
        'field': 'Alternative Action',
      },
    ];

    for (var field in requiredFields) {
      if (field['controller'].text.isEmpty) {
        _showAlertMessage('Please fill: ${field['field']}');
        return false;
      }
    }

    final age = int.tryParse(_ageController.text);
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
        Uri.parse('${baseUrl}applications/police_api.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'user_id': currentUser!.id,
          'full_name': _discordNameController.text,
          'age': int.parse(_ageController.text),
          'discord_id': _discordIdController.text,
          'previous_experience': _backstoryController.text,
          'play_time':
              'Not specified', // You can add a field for this if needed
          'motivation': _policeReasonController.text,
          'strengths': _situation1Controller.text,
          'weaknesses': _situation2Controller.text,
          'scenario_handling': _arrestController.text,
          'availability': _alternativeActionController.text,
          'timezone': 'Not specified', // You can add a field for this if needed
        }),
      );

      final result = json.decode(response.body);

      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Police Application submitted successfully!'),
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
              'Police Application',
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
          Icon(Icons.local_police, color: Colors.blue, size: 50),
          SizedBox(height: 8),
          Text(
            'Police Department Application',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Join our police force and help maintain order in the city. Be creative and provide detailed answers.',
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
            'Discord Name:',
            'Ex: user#0000',
            _discordNameController,
          ),
          _buildQuestion(
            'Discord ID:',
            'Ex: 17332629689642',
            _discordIdController,
            isNumber: true,
          ),
          _buildQuestion(
            'IRL Age (must be 18+):',
            '18',
            _ageController,
            isNumber: true,
          ),
          _buildQuestion(
            'Character Name + Nationality:',
            'Type here...',
            _characterInfoController,
          ),

          // Section 2: Character Background
          _buildSectionHeader('📝 Character Background'),
          _buildLargeQuestion(
            'What is your character\'s Backstory?',
            'Be creative and detailed about your character\'s history...',
            _backstoryController,
            height: 120,
          ),
          _buildLargeQuestion(
            'Why did you choose to be a police officer?',
            'Explain your motivation for joining the police force...',
            _policeReasonController,
            height: 100,
          ),

          // Section 3: Situations
          _buildSectionHeader('🚨 Situational Questions'),

          // Situation 1
          _buildSituationCard(
            'Situation 1:',
            'It\'s a quiet afternoon where you were patrolling around the city with your colleague down the main street, eyes scanning for any signs of trouble. Suddenly, you heard a scream coming from the Central garage area, you turned to see a masked man dragging a struggling individual into a van. You sprinted to the scene and you confronted the kidnapper. The kidnapper stopped his van and told you : I kidnapped someone to do a Fleeca Bank robbery, Follow me ! What will you do in this situation ?',
            _situation1Controller,
          ),

          // Situation 2
          _buildSituationCard(
            'Situation 2:',
            'It\'s a great evening you were patrolling the streets in a marked police cruiser. The radar beeps, indicating a car speeding slightly over the limit. You flip on the lights and signals the car to pull over. The vehicle, a sleek black sedan, complies and pulls to the side of the road. You approached the driver\'s window, cautiously keeping an eye on the occupants. The driver, a young woman, looks a bit nervous but cooperates, handing over the requested documents. You returned to the cruiser to run the license plate through the Mobile Data Terminal (MDT). The results come back indicating that the license plate is unknown. When you returned to the woman, she told you that the car is a rental and she gave you the rental papers with /do :',
            _situation2Controller,
          ),

          // Arrest Decision
          _buildLargeQuestion(
            'Will you arrest her in this case or not? and why? why not?',
            'Explain your decision-making process...',
            _arrestController,
            height: 100,
          ),

          // Alternative Action
          _buildLargeQuestion(
            'Not the above (explain what do you do in this situation)?',
            'Describe your alternative approach...',
            _alternativeActionController,
            height: 100,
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
        border: Border.all(color: Colors.blue, width: 1),
        color: Colors.blue.withOpacity(0.1),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.blue,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSituationCard(
    String title,
    String description,
    TextEditingController controller,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 1),
        color: Colors.grey[900]?.withOpacity(0.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(color: Color(0xFFB0B0B0), fontSize: 13),
          ),
          const SizedBox(height: 12),
          _buildLargeInputField(
            'Your response:',
            'Type your detailed response here...',
            controller,
            height: 120,
          ),
        ],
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

  Widget _buildLargeInputField(
    String label,
    String hint,
    TextEditingController controller, {
    double height = 100,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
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
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.blue, width: 2),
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
                  const Icon(Icons.local_police, color: Colors.blue, size: 20),
                const SizedBox(width: 12),
                Text(
                  _isSubmitting ? 'Submitting...' : 'Submit Police Application',
                  style: const TextStyle(
                    color: Colors.blue,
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
    _discordNameController.dispose();
    _discordIdController.dispose();
    _ageController.dispose();
    _characterInfoController.dispose();
    _backstoryController.dispose();
    _policeReasonController.dispose();
    _situation1Controller.dispose();
    _situation2Controller.dispose();
    _arrestController.dispose();
    _alternativeActionController.dispose();
    super.dispose();
  }
}
