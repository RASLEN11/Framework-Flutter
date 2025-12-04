// lib/Applications/SheriffApplicationPage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class SheriffApplicationPage extends StatefulWidget {
  const SheriffApplicationPage({super.key});

  @override
  State<SheriffApplicationPage> createState() => _SheriffApplicationPageState();
}

class _SheriffApplicationPageState extends State<SheriffApplicationPage> {
  final TextEditingController _realNameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _characterNameController =
      TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _playedSheriffController =
      TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _whyLawEnforcementController =
      TextEditingController();
  final TextEditingController _differenceController = TextEditingController();
  final TextEditingController _goalController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  final TextEditingController _divisionController = TextEditingController();
  final TextEditingController _roleAssumptionController =
      TextEditingController();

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
      {'controller': _realNameController, 'field': 'Real Name'},
      {'controller': _ageController, 'field': 'Age'},
      {'controller': _characterNameController, 'field': 'Character Name'},
      {'controller': _experienceController, 'field': 'Roleplay Experience'},
      {
        'controller': _playedSheriffController,
        'field': 'Previous Sheriff Experience',
      },
      {
        'controller': _whyLawEnforcementController,
        'field': 'Why Law Enforcement',
      },
      {
        'controller': _differenceController,
        'field': 'Sheriff vs Police Difference',
      },
      {'controller': _goalController, 'field': 'LSSD Goals'},
      {'controller': _divisionController, 'field': 'Preferred Division'},
      {'controller': _roleAssumptionController, 'field': 'Role Assumption'},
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
        Uri.parse('${baseUrl}applications/sheriff_api.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'user_id': currentUser!.id,
          'real_name': _realNameController.text,
          'age': int.parse(_ageController.text),
          'character_name': _characterNameController.text,
          'experience': _experienceController.text,
          'played_sheriff': _playedSheriffController.text,
          'previous_rank': _rankController.text,
          'why_law_enforcement': _whyLawEnforcementController.text,
          'difference': _differenceController.text,
          'goal': _goalController.text,
          'preferred_unit': _unitController.text,
          'preferred_division': _divisionController.text,
          'role_assumption': _roleAssumptionController.text,
        }),
      );

      final result = json.decode(response.body);

      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sheriff Application submitted successfully!'),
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
              'Sheriff Application',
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
          Icon(Icons.security, color: Colors.green, size: 50),
          SizedBox(height: 8),
          Text(
            'Sheriff Department Application',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Join the Los Santos Sheriff\'s Department and help maintain law and order in the county. Be creative and provide detailed answers.',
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
            'Real life name:',
            'Type here...',
            _realNameController,
          ),
          _buildQuestion(
            'Real Life Age (must be 18+):',
            '18',
            _ageController,
            isNumber: true,
          ),
          _buildQuestion(
            'Character name:',
            'NO troll names',
            _characterNameController,
          ),
          _buildLargeQuestion(
            'Roleplay Experience:',
            'Type here...',
            _experienceController,
            height: 80,
          ),

          // Section 2: Application Questions
          _buildSectionHeader('📝 Application Questions'),
          _buildLargeQuestion(
            'Q1: Did you play sheriff before?',
            'Be creative...',
            _playedSheriffController,
            height: 80,
          ),
          _buildQuestion(
            'Q2: If yes which rank did you reach?',
            'Type here...',
            _rankController,
          ),
          _buildLargeQuestion(
            'Q3: Why you wanna join the law enforcement:',
            'Type here...',
            _whyLawEnforcementController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Q4: What is the difference between Sheriff and Police?',
            'Type here...',
            _differenceController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Q5: What is your goal at LSSD?',
            'Type here...',
            _goalController,
            height: 100,
          ),
          _buildLargeQuestion(
            'Q6: If we accept you in LSSD what is the unit or the division you wanna join?',
            'Type here...',
            _unitController,
            height: 80,
          ),
          _buildQuestion(
            'Q7: Preferred division:',
            'Traffic unit, detective unit, special enforcement...',
            _divisionController,
          ),
          _buildLargeQuestion(
            'Q8: How do you assume the role of your character and how you do your job to the citizen?',
            'Type here...',
            _roleAssumptionController,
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
        border: Border.all(color: Colors.green, width: 1),
        color: Colors.green.withOpacity(0.1),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.green,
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
        border: Border.all(color: Colors.green, width: 2),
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
                  const Icon(Icons.security, color: Colors.green, size: 20),
                const SizedBox(width: 12),
                Text(
                  _isSubmitting
                      ? 'Submitting...'
                      : 'Submit Sheriff Application',
                  style: const TextStyle(
                    color: Colors.green,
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
    _realNameController.dispose();
    _ageController.dispose();
    _characterNameController.dispose();
    _experienceController.dispose();
    _playedSheriffController.dispose();
    _rankController.dispose();
    _whyLawEnforcementController.dispose();
    _differenceController.dispose();
    _goalController.dispose();
    _unitController.dispose();
    _divisionController.dispose();
    _roleAssumptionController.dispose();
    super.dispose();
  }
}
