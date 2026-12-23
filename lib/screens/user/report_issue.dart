import 'dart:typed_data';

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

  String? _selectedCategory;
  String _location = '';

  // Selected image files
  final List<XFile> _images = [];

  // Image bytes.
  // This works on Android AND Flutter Web.
  final List<Uint8List> _imageBytes = [];

  bool _isSubmitting = false;

  final Color primaryBlue = const Color(0xFF1685FF);
  final Color brightBlue = const Color(0xFF20B8FF);
  final Color background = const Color(0xFF061B38);
  final Color cardColor = const Color(0xFF092B55);

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: _buildHeader(),
            ),

            SliverToBoxAdapter(
              child: _buildHeroBanner(),
            ),

            SliverToBoxAdapter(
              child: _buildCategorySection(),
            ),

            SliverToBoxAdapter(
              child: _buildLocationSection(),
            ),

            SliverToBoxAdapter(
              child: _buildDescriptionSection(),
            ),

            SliverToBoxAdapter(
              child: _buildPhotoSection(),
            ),

            SliverToBoxAdapter(
              child: _buildSubmitButton(),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 30),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        12,
        18,
        12,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.10),
                ),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: Colors.white,
                size: 23,
              ),
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Report Issue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  'Help us make our city better',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1685FF),
                  Color(0xFF20C3FF),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: primaryBlue.withOpacity(0.25),
                  blurRadius: 14,
                ),
              ],
            ),
            child: const Icon(
              Icons.location_city_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // HERO BANNER
  // ============================================================

  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        18,
        8,
        18,
        5,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0B4F9A),
            Color(0xFF082B59),
          ],
        ),
        border: Border.all(
          color: brightBlue.withOpacity(0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryBlue.withOpacity(0.12),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: brightBlue.withOpacity(0.13),
              shape: BoxShape.circle,
              border: Border.all(
                color: brightBlue.withOpacity(0.35),
              ),
            ),
            child: const Icon(
              Icons.campaign_rounded,
              color: Color(0xFF69D7FF),
              size: 30,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your voice matters!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Report issues and help us build\na cleaner, safer and smarter city.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.68),
                    fontSize: 11,
                    height: 1.45,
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
  // CATEGORY
  // ============================================================

  Widget _buildCategorySection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        25,
        18,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            '1. Select Issue Category',
            'Choose the type of issue you want to report',
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _categoryCard(
                  title: 'Pothole',
                  icon: Icons.warning_amber_rounded,
                  color: const Color(0xFFFFA62B),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: _categoryCard(
                  title: 'Garbage',
                  icon: Icons.delete_outline_rounded,
                  color: const Color(0xFF19C99A),
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          Row(
            children: [
              Expanded(
                child: _categoryCard(
                  title: 'Streetlight',
                  icon: Icons.lightbulb_outline_rounded,
                  color: const Color(0xFF7956E8),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: _categoryCard(
                  title: 'Faulty Traffic Signal',
                  icon: Icons.traffic_rounded,
                  color: const Color(0xFF20B8FF),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _categoryCard({
    required String title,
    required IconData icon,
    required Color color,
  }) {
    final bool selected = _selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = title;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        height: 122,
        decoration: BoxDecoration(
          color: selected
              ? color.withOpacity(0.13)
              : cardColor,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: selected
                ? brightBlue
                : Colors.white.withOpacity(0.09),
            width: selected ? 1.8 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.18),
                    blurRadius: 16,
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 51,
              height: 51,
              decoration: BoxDecoration(
                color: color.withOpacity(0.16),
                shape: BoxShape.circle,
                border: Border.all(
                  color: color.withOpacity(0.25),
                ),
              ),
              child: Icon(
                icon,
                color: color,
                size: 27,
              ),
            ),

            const SizedBox(height: 9),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(
                    selected ? 1 : 0.75,
                  ),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            if (selected)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: brightBlue,
                  size: 13,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // LOCATION
  // ============================================================

  Widget _buildLocationSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        27,
        18,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            '2. Location',
            'Select the location or use your current location',
          ),

          const SizedBox(height: 13),

          GestureDetector(
            onTap: _chooseLocation,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: Colors.white.withOpacity(0.09),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: primaryBlue.withOpacity(0.13),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      color: Color(0xFF8BCBFF),
                      size: 25,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          _location.isEmpty
                              ? 'Choose Location'
                              : _location,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          _location.isEmpty
                              ? 'Tap to select a location'
                              : 'Location selected',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.45),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.white.withOpacity(0.45),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          GestureDetector(
            onTap: _useCurrentLocation,
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: brightBlue.withOpacity(0.8),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.my_location_rounded,
                    color: Color(0xFF20B8FF),
                    size: 21,
                  ),

                  SizedBox(width: 9),

                  Text(
                    'Use Current Location',
                    style: TextStyle(
                      color: Color(0xFF20B8FF),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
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
  // DESCRIPTION
  // ============================================================

  Widget _buildDescriptionSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        27,
        18,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            '3. Description',
            'Add more details about the issue',
          ),

          const SizedBox(height: 13),

          Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: Colors.white.withOpacity(0.09),
              ),
            ),
            child: TextField(
              controller: _descriptionController,
              maxLines: 6,
              maxLength: 500,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
              cursorColor: brightBlue,
              decoration: InputDecoration(
                hintText:
                    'Describe the issue in detail...',
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.35),
                  fontSize: 12,
                ),
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(
                    left: 14,
                    right: 8,
                    top: 15,
                  ),
                  child: Icon(
                    Icons.description_outlined,
                    color: Color(0xFF75BFFF),
                    size: 23,
                  ),
                ),
                prefixIconConstraints:
                    const BoxConstraints(
                  minWidth: 45,
                  minHeight: 45,
                ),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.fromLTRB(
                  0,
                  17,
                  14,
                  10,
                ),
                counterStyle: TextStyle(
                  color: Colors.white.withOpacity(0.35),
                  fontSize: 9,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PHOTOS
  // ============================================================

  Widget _buildPhotoSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        27,
        18,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                '4. Add Photos',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(width: 5),

              Text(
                '(Optional)',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.45),
                  fontSize: 11,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Text(
            'Upload clear photos to help us understand the issue better',
            style: TextStyle(
              color: Colors.white.withOpacity(0.48),
              fontSize: 11,
            ),
          ),

          const SizedBox(height: 14),

          _buildPhotoGrid(),
        ],
      ),
    );
  }

  Widget _buildPhotoGrid() {
    return Wrap(
      spacing: 9,
      runSpacing: 9,
      children: [
        if (_images.length < 5)
          GestureDetector(
            onTap: _showImageSourceDialog,
            child: Container(
              width: 105,
              height: 105,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: brightBlue.withOpacity(0.8),
                ),
              ),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: primaryBlue.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: Color(0xFF42BCFF),
                      size: 23,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Add Photo',
                    style: TextStyle(
                      color: Color(0xFF7BCBFF),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    '${_images.length}/5',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.35),
                      fontSize: 8,
                    ),
                  ),
                ],
              ),
            ),
          ),

        ...List.generate(
          _images.length,
          (index) {
            return _photoPreview(
              _imageBytes[index],
              index,
            );
          },
        ),
      ],
    );
  }

  // ============================================================
  // WEB + ANDROID IMAGE PREVIEW
  // ============================================================

  Widget _photoPreview(
    Uint8List imageBytes,
    int index,
  ) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.memory(
            imageBytes,
            width: 105,
            height: 105,
            fit: BoxFit.cover,
            errorBuilder: (
              context,
              error,
              stackTrace,
            ) {
              return Container(
                width: 105,
                height: 105,
                color: const Color(0xFF0D315D),
                child: const Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.white54,
                ),
              );
            },
          ),
        ),

        Positioned(
          top: 6,
          right: 6,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _images.removeAt(index);
                _imageBytes.removeAt(index);
              });
            },
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.65),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.4),
                ),
              ),
              child: const Icon(
                Icons.close_rounded,
                color: Colors.white,
                size: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // SUBMIT BUTTON
  // ============================================================

  Widget _buildSubmitButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        28,
        18,
        0,
      ),
      child: SizedBox(
        height: 55,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _isSubmitting
              ? null
              : _submitReport,
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlue,
            disabledBackgroundColor:
                primaryBlue.withOpacity(0.5),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: _isSubmitting
              ? const SizedBox(
                  width: 23,
                  height: 23,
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
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  // ============================================================
  // SECTION HEADING
  // ============================================================

  Widget _sectionHeading(
    String title,
    String subtitle,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),

        const SizedBox(height: 4),

        Padding(
          padding: const EdgeInsets.only(
            left: 2,
          ),
          child: Text(
            subtitle,
            style: TextStyle(
              color: Colors.white.withOpacity(0.50),
              fontSize: 11,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // IMAGE PICKER
  // ============================================================

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF092B55),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius:
                        BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 22),

                const Text(
                  'Add Photo',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Choose how you want to add the photo',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.45),
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 22),

                Row(
                  children: [
                    Expanded(
                      child: _imageSourceOption(
                        Icons.camera_alt_rounded,
                        'Camera',
                        const Color(0xFF1685FF),
                        () {
                          Navigator.pop(context);

                          _pickImage(
                            ImageSource.camera,
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: _imageSourceOption(
                        Icons.photo_library_rounded,
                        'Gallery',
                        const Color(0xFF7956E8),
                        () {
                          Navigator.pop(context);

                          _pickImage(
                            ImageSource.gallery,
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _imageSourceOption(
    IconData icon,
    String title,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 18,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: color.withOpacity(0.25),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 29,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PICK IMAGE
  // ============================================================

  Future<void> _pickImage(
    ImageSource source,
  ) async {
    try {
      if (_images.length >= 5) {
        _showSnackBar(
          'You can add a maximum of 5 photos.',
        );
        return;
      }

      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
        maxHeight: 1600,
      );

      if (image == null) {
        return;
      }

      // IMPORTANT:
      // Read the image as bytes.
      // This works on Chrome, Android, Windows, etc.
      final Uint8List bytes = await image.readAsBytes();

      if (!mounted) return;

      setState(() {
        _images.add(image);
        _imageBytes.add(bytes);
      });

      _showSnackBar(
        'Photo added successfully.',
      );
    } catch (e) {
      if (!mounted) return;

      _showSnackBar(
        'Unable to select image.',
      );
    }
  }

  // ============================================================
  // LOCATION
  // ============================================================

  void _chooseLocation() {
    setState(() {
      _location = 'Selected location';
    });

    _showSnackBar(
      'Location selected.',
    );
  }

  void _useCurrentLocation() {
    setState(() {
      _location = 'Current location';
    });

    _showSnackBar(
      'Current location selected.',
    );
  }

  // ============================================================
  // SUBMIT
  // ============================================================

  Future<void> _submitReport() async {
    if (_selectedCategory == null) {
      _showSnackBar(
        'Please select an issue category.',
      );
      return;
    }

    if (_location.isEmpty) {
      _showSnackBar(
        'Please select the issue location.',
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

    await Future.delayed(
      const Duration(seconds: 1),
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
          backgroundColor: const Color(0xFF092B55),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFF19C99A)
                        .withOpacity(0.13),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Color(0xFF19C99A),
                    size: 42,
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  'Report Submitted!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Your ${_selectedCategory ?? 'issue'} report has been submitted successfully.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: primaryBlue.withOpacity(0.10),
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.track_changes_rounded,
                        color: Color(0xFF20B8FF),
                        size: 20,
                      ),

                      SizedBox(width: 9),

                      Expanded(
                        child: Text(
                          'You can track the status of your report from My Issues.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(13),
                      ),
                    ),
                    child: const Text(
                      'Done',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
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
        backgroundColor: const Color(0xFF123B70),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}