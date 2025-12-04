// lib/Applications/EMSApplicationPage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class EMSApplicationPage extends StatefulWidget {
  const EMSApplicationPage({super.key});

  @override
  State<EMSApplicationPage> createState() => _EMSApplicationPageState();
}

class _EMSApplicationPageState extends State<EMSApplicationPage> {
  final TextEditingController _discordNameController = TextEditingController();
  final TextEditingController _discordIdController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _characterNameController =
      TextEditingController();
  final TextEditingController _backstoryController = TextEditingController();
  final TextEditingController _objectiveController = TextEditingController();
  final TextEditingController _positionController = TextEditingController();
  final TextEditingController _gunFightController = TextEditingController();
  final TextEditingController _certificationController =
      TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _whyEMSController = TextEditingController();
  final TextEditingController _hoursController = TextEditingController();

  bool _isSubmitting = false;
  bool _showAlert = false;
  String _alertMessage = '';

  void _showAlertMessage(String message) {
    setState(() {
      _showAlert = true;
      _alertMessage = message;
    });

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
      {'controller': _characterNameController, 'field': 'Character Name'},
      {'controller': _backstoryController, 'field': 'Character Backstory'},
      {'controller': _objectiveController, 'field': 'Objective as EMS'},
      {'controller': _positionController, 'field': 'Position'},
      {'controller': _gunFightController, 'field': 'Gun Fight Reaction'},
      {'controller': _certificationController, 'field': 'Certification'},
      {'controller': _experienceController, 'field': 'Experience'},
      {'controller': _whyEMSController, 'field': 'Why EMS'},
      {'controller': _hoursController, 'field': 'Hours Available'},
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
        Uri.parse('${baseUrl}applications/ems_api.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'user_id': currentUser!.id,
          'discord_name': _discordNameController.text,
          'discord_id': _discordIdController.text,
          'age': int.parse(_ageController.text),
          'character_name': _characterNameController.text,
          'backstory': _backstoryController.text,
          'objective': _objectiveController.text,
          'position': _positionController.text,
          'gun_fight_reaction': _gunFightController.text,
          'certification': _certificationController.text,
          'experience': _experienceController.text,
          'why_ems': _whyEMSController.text,
          'hours': _hoursController.text,
        }),
      );

      final result = json.decode(response.body);

      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('EMS Application submitted successfully!'),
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
          const Expanded(
            child: Text(
              'EMS Application',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Spacer(),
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
          Icon(Icons.medical_services, color: Colors.red, size: 50),
          SizedBox(height: 8),
          Text(
            'EMS Department Application',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Join our Emergency Medical Services team and help save lives in the city. Be creative and provide detailed answers.',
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
            'Character Name:',
            'Type here...',
            _characterNameController,
          ),

          // Section 2: Application Questions
          _buildSectionHeader('📝 Application Questions'),
          _buildLargeQuestion(
            'Q1: What is your character\'s Backstory?',
            'Be creative...',
            _backstoryController,
            height: 120,
          ),
          _buildLargeQuestion(
            'Q2: Your objective as an EMS:',
            'Type here...',
            _objectiveController,
            height: 100,
          ),
          _buildQuestion(
            'Q3: Position applying for:',
            'Emt Basic, Emt Intermediate, Paramedic, Dispatcher, Surgeon, Other',
            _positionController,
          ),
          _buildLargeQuestion(
            'Q4: There is a gun fight next to you and you were on duty? What\'s your reaction? How you will interact in this situation?',
            'Type here...',
            _gunFightController,
            height: 120,
          ),
          _buildLargeQuestion(
            'Q5: Professional certification/license held?',
            'Type here...',
            _certificationController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Q6: Describe your experience in EMS or a related field:',
            'Type here...',
            _experienceController,
            height: 120,
          ),
          _buildLargeQuestion(
            'Q7: Why do you want to work as a EMS:',
            'Type here...',
            _whyEMSController,
            height: 120,
          ),
          _buildQuestion(
            'Q8: How many hours you can be in game?',
            'Type here...',
            _hoursController,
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
        border: Border.all(color: Colors.red, width: 1),
        color: Colors.red.withOpacity(0.1),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.red,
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
        border: Border.all(color: Colors.red, width: 2),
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
                    Icons.medical_services,
                    color: Colors.red,
                    size: 20,
                  ),
                const SizedBox(width: 12),
                Text(
                  _isSubmitting ? 'Submitting...' : 'Submit EMS Application',
                  style: const TextStyle(
                    color: Colors.red,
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
    _discordNameController.dispose();
    _discordIdController.dispose();
    _ageController.dispose();
    _characterNameController.dispose();
    _backstoryController.dispose();
    _objectiveController.dispose();
    _positionController.dispose();
    _gunFightController.dispose();
    _certificationController.dispose();
    _experienceController.dispose();
    _whyEMSController.dispose();
    _hoursController.dispose();
    super.dispose();
  }
}
