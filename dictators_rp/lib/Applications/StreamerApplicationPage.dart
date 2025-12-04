// lib/Applications/StreamerApplicationPage.dart
import 'package:flutter/material.dart';
import '../Widgets/globals.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class StreamerApplicationPage extends StatefulWidget {
  const StreamerApplicationPage({super.key});

  @override
  State<StreamerApplicationPage> createState() =>
      _StreamerApplicationPageState();
}

class _StreamerApplicationPageState extends State<StreamerApplicationPage> {
  final TextEditingController _discordNameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _discordIdController = TextEditingController();
  final TextEditingController _platformController = TextEditingController();
  final TextEditingController _channelLinkController = TextEditingController();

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
      {'controller': _ageController, 'field': 'Age'},
      {'controller': _discordIdController, 'field': 'Discord ID'},
      {'controller': _platformController, 'field': 'Streaming Platform'},
      {'controller': _channelLinkController, 'field': 'Channel Link'},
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

    // Basic URL validation
    final url = _channelLinkController.text;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      _showAlertMessage(
        'Please enter a valid URL starting with http:// or https://',
      );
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
        Uri.parse('${baseUrl}applications/streamer_api.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'user_id': currentUser!.id,
          'discord_name': _discordNameController.text,
          'age': int.parse(_ageController.text),
          'discord_id': _discordIdController.text,
          'platform': _platformController.text,
          'channel_link': _channelLinkController.text,
        }),
      );

      final result = json.decode(response.body);

      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Streamer Application submitted successfully!'),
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
              'Streamer Application',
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
          Icon(Icons.live_tv, color: Colors.purple, size: 50),
          SizedBox(height: 8),
          Text(
            'Streamer Application',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Join our streaming community and share your roleplay experiences. Provide accurate information for verification.',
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
          // Section: Streamer Information
          _buildSectionHeader('🎥 Streamer Information'),
          _buildQuestion(
            'Discord Name:',
            'Ex: user#0000',
            _discordNameController,
          ),
          _buildQuestion(
            'Age (must be 18+):',
            '18',
            _ageController,
            isNumber: true,
          ),
          _buildQuestion(
            'Discord ID:',
            'Ex: 17332629689642',
            _discordIdController,
            isNumber: true,
          ),
          _buildQuestion(
            'Streaming Platform:',
            'Nimo, kick, trovo, twitch, youtube ....',
            _platformController,
          ),
          _buildQuestion(
            'Channel Link:',
            'Must be a valid URL',
            _channelLinkController,
            isUrl: true,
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
        border: Border.all(color: Colors.purple, width: 1),
        color: Colors.purple.withOpacity(0.1),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.purple,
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
    bool isUrl = false,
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
            keyboardType: isNumber
                ? TextInputType.number
                : (isUrl ? TextInputType.url : TextInputType.text),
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
        border: Border.all(color: Colors.purple, width: 2),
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
                  const Icon(Icons.live_tv, color: Colors.purple, size: 20),
                const SizedBox(width: 12),
                Text(
                  _isSubmitting
                      ? 'Submitting...'
                      : 'Submit Streamer Application',
                  style: const TextStyle(
                    color: Colors.purple,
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
    _ageController.dispose();
    _discordIdController.dispose();
    _platformController.dispose();
    _channelLinkController.dispose();
    super.dispose();
  }
}
