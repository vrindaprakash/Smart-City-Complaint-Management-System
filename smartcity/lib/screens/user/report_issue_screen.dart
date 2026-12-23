import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final ImagePicker _picker = ImagePicker();

  final TextEditingController _descriptionController =
      TextEditingController();

  File? _selectedImage;

  String _location = 'Location not selected';

  // AI CLASSIFICATION RESULTS
  String? _detectedCategory;
  String? _detectedSeverity;
  String? _department;
  double? _confidence;

  bool _isAnalyzing = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  // ============================================================
  // CAMERA
  // ============================================================

  Future<void> _pickFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (image == null) return;

      setState(() {
        _selectedImage = File(image.path);
        _clearAIResults();
      });

      await _analyzeImage();
    } catch (e) {
      _showSnackBar('Unable to open camera.');
    }
  }

  // ============================================================
  // GALLERY
  // ============================================================

  Future<void> _pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) return;

      setState(() {
        _selectedImage = File(image.path);
        _clearAIResults();
      });

      await _analyzeImage();
    } catch (e) {
      _showSnackBar('Unable to select image.');
    }
  }

  // ============================================================
  // CLEAR AI RESULT
  // ============================================================

  void _clearAIResults() {
    _detectedCategory = null;
    _detectedSeverity = null;
    _department = null;
    _confidence = null;
  }

  // ============================================================
  // AI ANALYSIS
  // ============================================================

  Future<void> _analyzeImage() async {
    if (_selectedImage == null) return;

    setState(() {
      _isAnalyzing = true;
      _clearAIResults();
    });

    /*
      ============================================================
      AI MODEL WILL BE CONNECTED HERE
      ============================================================

      FINAL ISSUE CLASSES:

      0 -> Pothole
      1 -> Garbage
      2 -> Streetlight
      3 -> Faulty Traffic Signal

      FINAL SEVERITY CLASSES:

      0 -> Low
      1 -> Medium
      2 -> High

      The real TensorFlow Lite model will provide:

      detectedCategory
      detectedSeverity
      confidence

      We do NOT use fake filename/image logic.
      ============================================================
    */

    await Future.delayed(
      const Duration(seconds: 2),
    );

    if (!mounted) return;

    setState(() {
      _isAnalyzing = false;
    });

    _showSnackBar(
      'Image uploaded. AI model is ready to be connected.',
    );
  }

  // ============================================================
  // DEPARTMENT ROUTING
  // ============================================================

  String getDepartmentForCategory(String category) {
    switch (category) {
      case 'Pothole':
        return 'Public Works Department (PWD)';

      case 'Garbage':
        return 'Municipal Waste Department';

      case 'Streetlight':
        return 'Electrical / Streetlight Department';

      case 'Faulty Traffic Signal':
        return 'Traffic / Signal Authority';

      default:
        return 'Department not assigned';
    }
  }

  // ============================================================
  // LOCATION
  // ============================================================

  void _useCurrentLocation() {
    setState(() {
      _location = 'Current location';
    });

    _showSnackBar(
      'Current location selected.',
    );
  }

  void _chooseLocation() {
    setState(() {
      _location = 'Selected location';
    });

    _showSnackBar(
      'Location selected.',
    );
  }

  // ============================================================
  // SUBMIT
  // ============================================================

  Future<void> _submitReport() async {
    if (_selectedImage == null) {
      _showSnackBar(
        'Please upload or take a photo first.',
      );
      return;
    }

    if (_detectedCategory == null ||
        _detectedSeverity == null ||
        _department == null) {
      _showSnackBar(
        'AI classification must be completed before submitting.',
      );
      return;
    }

    if (_location == 'Location not selected') {
      _showSnackBar(
        'Please select a location.',
      );
      return;
    }

    if (_descriptionController.text.trim().isEmpty) {
      _showSnackBar(
        'Please describe the issue.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // Temporary simulation.
    // Later this will send the complaint to Node.js + MySQL.
    await Future.delayed(
      const Duration(seconds: 2),
    );

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    _showSuccessDialog();
  }

  // ============================================================
  // SUCCESS DIALOG
  // ============================================================

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: const Color(0xFF101B35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 72,
                  width: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF19D3AE).withOpacity(0.15),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 42,
                    color: Color(0xFF19D3AE),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Report Submitted',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Your complaint has been recorded and forwarded to the appropriate authority.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF9CA9C7),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 20),

                if (_detectedCategory != null)
                  _summaryRow(
                    Icons.category_outlined,
                    'Issue',
                    _detectedCategory!,
                  ),

                if (_detectedSeverity != null)
                  _summaryRow(
                    Icons.warning_amber_rounded,
                    'Severity',
                    _detectedSeverity!,
                  ),

                if (_department != null)
                  _summaryRow(
                    Icons.account_balance_outlined,
                    'Department',
                    _department!,
                  ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00B8FF),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Done',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================================
  // SNACKBAR
  // ============================================================

  void _showSnackBar(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF162544),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ============================================================
  // SUMMARY ROW
  // ============================================================

  Widget _summaryRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 19,
            color: const Color(0xFF00B8FF),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: const TextStyle(
                      color: Color(0xFF8D9AB7),
                      fontSize: 13,
                    ),
                  ),
                  TextSpan(
                    text: value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071225),

      appBar: AppBar(
        backgroundColor: const Color(0xFF071225),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Report Issue',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            20,
            8,
            20,
            30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHero(),

              const SizedBox(height: 24),

              _sectionTitle(
                'Capture the Issue',
                'Upload a photo so SmartCity AI can identify the problem.',
              ),

              const SizedBox(height: 14),

              _buildImageSection(),

              const SizedBox(height: 24),

              _sectionTitle(
                'AI Analysis',
                'Issue type and severity are detected automatically.',
              ),

              const SizedBox(height: 14),

              _buildAISection(),

              const SizedBox(height: 24),

              _sectionTitle(
                'Location',
                'Tell us where the issue is located.',
              ),

              const SizedBox(height: 14),

              _buildLocationSection(),

              const SizedBox(height: 24),

              _sectionTitle(
                'Description',
                'Add additional details about the problem.',
              ),

              const SizedBox(height: 14),

              _buildDescription(),

              const SizedBox(height: 30),

              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HERO
  // ============================================================

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF102A50),
            Color(0xFF0B1C38),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: const Color(0xFF1B4C78),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 58,
            width: 58,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: const Color(0xFF00B8FF).withOpacity(0.13),
            ),
            child: const Icon(
              Icons.location_city_rounded,
              color: Color(0xFF00B8FF),
              size: 30,
            ),
          ),

          const SizedBox(width: 16),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your voice matters',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Help us make your city safer, cleaner and smarter.',
                  style: TextStyle(
                    color: Color(0xFF9CA9C7),
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _sectionTitle(
    String title,
    String subtitle,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF7F8DAA),
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // IMAGE SECTION
  // ============================================================

  Widget _buildImageSection() {
    if (_selectedImage == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xFF0D1A31),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: const Color(0xFF1D3153),
          ),
        ),
        child: Column(
          children: [
            Container(
              height: 78,
              width: 78,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00B8FF).withOpacity(0.1),
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                size: 35,
                color: Color(0xFF00B8FF),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Add a photo of the issue',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'AI will identify the issue and severity automatically.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF7F8DAA),
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: _imageButton(
                    icon: Icons.camera_alt_outlined,
                    label: 'Camera',
                    onTap: _pickFromCamera,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _imageButton(
                    icon: Icons.photo_library_outlined,
                    label: 'Gallery',
                    onTap: _pickFromGallery,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0D1A31),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFF1D3153),
        ),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(22),
            ),
            child: Image.file(
              _selectedImage!,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: Color(0xFF19D3AE),
                  size: 20,
                ),

                const SizedBox(width: 8),

                const Expanded(
                  child: Text(
                    'Image selected',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                TextButton(
                  onPressed: _pickFromGallery,
                  child: const Text(
                    'Change',
                    style: TextStyle(
                      color: Color(0xFF00B8FF),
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

  Widget _imageButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF132542),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFF234266),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFF00B8FF),
              size: 25,
            ),
            const SizedBox(height: 7),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // AI SECTION
  // ============================================================

  Widget _buildAISection() {
    if (_isAnalyzing) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xFF0D1A31),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF00B8FF).withOpacity(0.35),
          ),
        ),
        child: const Column(
          children: [
            SizedBox(
              height: 35,
              width: 35,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: Color(0xFF00B8FF),
              ),
            ),

            SizedBox(height: 16),

            Text(
              'Analyzing image...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 6),

            Text(
              'SmartCity AI is identifying the issue and severity.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF7F8DAA),
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    if (_detectedCategory == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF0D1A31),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF1D3153),
          ),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.auto_awesome,
              color: Color(0xFF00B8FF),
              size: 28,
            ),

            SizedBox(width: 14),

            Expanded(
              child: Text(
                'Upload an image to let SmartCity AI identify the issue, severity and responsible department.',
                style: TextStyle(
                  color: Color(0xFF9CA9C7),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1A31),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF19D3AE).withOpacity(0.35),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xFF19D3AE).withOpacity(0.12),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF19D3AE),
                ),
              ),

              const SizedBox(width: 13),

              const Expanded(
                child: Text(
                  'AI Detection Complete',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),

              const Icon(
                Icons.check_circle,
                color: Color(0xFF19D3AE),
              ),
            ],
          ),

          const SizedBox(height: 18),

          _aiInfoRow(
            Icons.category_outlined,
            'Detected Issue',
            _detectedCategory!,
          ),

          const SizedBox(height: 10),

          _aiInfoRow(
            Icons.warning_amber_rounded,
            'Severity',
            _detectedSeverity ?? 'Not detected',
          ),

          const SizedBox(height: 10),

          _aiInfoRow(
            Icons.account_balance_outlined,
            'Department',
            _department ?? 'Not assigned',
          ),

          if (_confidence != null) ...[
            const SizedBox(height: 10),

            _aiInfoRow(
              Icons.analytics_outlined,
              'Confidence',
              '${(_confidence! * 100).toStringAsFixed(1)}%',
            ),
          ],
        ],
      ),
    );
  }

  Widget _aiInfoRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFF132542),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF00B8FF),
            size: 20,
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Color(0xFF8795B1),
                fontSize: 12,
              ),
            ),
          ),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LOCATION
  // ============================================================

  Widget _buildLocationSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1A31),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF1D3153),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xFF00B8FF).withOpacity(0.1),
                ),
                child: const Icon(
                  Icons.location_on_outlined,
                  color: Color(0xFF00B8FF),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  _location,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _useCurrentLocation,
                  icon: const Icon(
                    Icons.my_location,
                    size: 18,
                  ),
                  label: const Text(
                    'Current Location',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF00B8FF),
                    side: const BorderSide(
                      color: Color(0xFF24517A),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _chooseLocation,
                  icon: const Icon(
                    Icons.map_outlined,
                    size: 18,
                  ),
                  label: const Text('Choose'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(
                      color: Color(0xFF24517A),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DESCRIPTION
  // ============================================================

  Widget _buildDescription() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D1A31),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF1D3153),
        ),
      ),
      child: TextField(
        controller: _descriptionController,
        maxLines: 5,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
        decoration: const InputDecoration(
          hintText: 'Describe what you observed...',
          hintStyle: TextStyle(
            color: Color(0xFF65738F),
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.only(
              left: 15,
              right: 10,
              top: 14,
            ),
            child: Icon(
              Icons.edit_note_rounded,
              color: Color(0xFF00B8FF),
            ),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16),
        ),
      ),
    );
  }

  // ============================================================
  // SUBMIT BUTTON
  // ============================================================

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: _isSubmitting
            ? null
            : _submitReport,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00B8FF),
          disabledBackgroundColor: const Color(0xFF16425F),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
        child: _isSubmitting
            ? const SizedBox(
                height: 23,
                width: 23,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : const Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.send_rounded,
                    size: 20,
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Submit Report',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}