import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/app_localizations.dart';

/// Main screen of the app.
///
/// Beginner tip:
/// - `StatefulWidget` is used when the UI changes over time.
/// - This screen changes when user selects image, loads results, or sees errors.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Local state used to render the UI.
  File? _image;
  final ImagePicker _picker = ImagePicker();

  // Opens camera/gallery, stores selected image, and clears old results.
  Future<void> _pickImage(ImageSource source) async {
    final picked = await _picker.pickImage(source: source, imageQuality: 90);
    if (picked == null) return;
    setState(() {
      _image = File(picked.path);
    });
  }

  void _openMedicalHistory() {
    final t = AppLocalizations.of(context);
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.t('pleaseCaptureFirst'))),
      );
      return;
    }
    Navigator.of(context).pushNamed('/medical-history', arguments: _image);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 46,
                    height: 46,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: Icon(
                        Icons.arrow_back,
                        size: 22,
                        color: Colors.white,
                        textDirection: Directionality.of(context),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    t.t('captureSkin'),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111111),
                    ),
                  ),
                  const Spacer(),
                  const LanguageSwitcherButton(),
                ],
              ),
              const SizedBox(height: 20),
              AspectRatio(
                aspectRatio: 0.88,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: _image == null
                            ? Container(color: Colors.black)
                            : Image.file(_image!, fit: BoxFit.cover),
                      ),
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _GridPainter(),
                        ),
                      ),
                      const Positioned.fill(child: _FrameCorners()),
                      Align(
                        alignment: const Alignment(0, 0.90),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            t.t('alignSkinInsideFrame'),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _controlButton(
                    icon: Icons.arrow_upward,
                    label: t.t('upload'),
                    onPressed: () => _pickImage(ImageSource.gallery),
                  ),
                  const SizedBox(width: 45),
                  GestureDetector(
                    onTap: _openMedicalHistory,
                    child: Column(
                      children: [
                        Container(
                          width: 92,
                          height: 92,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                          child: Center(
                            child: Container(
                              width: 76,
                              height: 76,
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Container(
                                  width: 22,
                                  height: 22,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          t.t('capture'),
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF4F4F4F),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 45),
                  _controlButton(
                    icon: Icons.auto_awesome,
                    label: t.t('flash'),
                    onPressed: () => _pickImage(ImageSource.camera),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                t.t('beforeYouScan'),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5F5F5F),
                  letterSpacing: 3.2,
                ),
              ),
              const SizedBox(height: 12),
              _tipItem('1', t.t('tip1')),
              const SizedBox(height: 8),
              _tipItem('2', t.t('tip2')),
              const SizedBox(height: 8),
              _tipItem('3', t.t('tip3')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _controlButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        SizedBox(
          width: 58,
          height: 58,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFDFDFDF)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: EdgeInsets.zero,
            ),
            onPressed: onPressed,
            child: Icon(icon, color: Colors.black, size: 24),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF4F4F4F),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _tipItem(String number, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          margin: const EdgeInsets.only(top: 2),
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              height: 1.3,
              color: Color(0xFF2B2B2B),
            ),
          ),
        ),
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E1E1E)
      ..strokeWidth = 1;
    const step = 45.0;
    for (double x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FrameCorners extends StatelessWidget {
  const _FrameCorners();

  @override
  Widget build(BuildContext context) {
    const cornerColor = Colors.white;
    const length = 28.0;
    const stroke = 4.0;

    Widget corner({
      required Alignment alignment,
      required Border border,
    }) {
      return Align(
        alignment: alignment,
        child: Container(
          width: length,
          height: length,
          decoration: BoxDecoration(border: border),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(14),
      child: Stack(
        children: [
          corner(
            alignment: Alignment.topLeft,
            border: const Border(
              top: BorderSide(color: cornerColor, width: stroke),
              left: BorderSide(color: cornerColor, width: stroke),
            ),
          ),
          corner(
            alignment: Alignment.topRight,
            border: const Border(
              top: BorderSide(color: cornerColor, width: stroke),
              right: BorderSide(color: cornerColor, width: stroke),
            ),
          ),
          corner(
            alignment: Alignment.bottomLeft,
            border: const Border(
              bottom: BorderSide(color: cornerColor, width: stroke),
              left: BorderSide(color: cornerColor, width: stroke),
            ),
          ),
          corner(
            alignment: Alignment.bottomRight,
            border: const Border(
              bottom: BorderSide(color: cornerColor, width: stroke),
              right: BorderSide(color: cornerColor, width: stroke),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF5A5A5A), width: 3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
