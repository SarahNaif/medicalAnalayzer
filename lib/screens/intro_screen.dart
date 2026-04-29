import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/cta_label_with_arrow.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: LanguageSwitcherButton(),
              ),
              const SizedBox(height: 12),
              Text(
                t.t('goodMorning'),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7A7A7A),
                  letterSpacing: 2.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.t('helloSarah'),
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  height: 1.02,
                  color: Colors.black,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                t.t('keepSkinInCheck'),
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF5E5E5E),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 24),
              Container(
                height: 225,
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 18),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.t('todaysCheck'),
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF8D8D8D),
                        letterSpacing: 2.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t.t('earlyDetection'),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        height: 1.3,
       
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                     const SizedBox(height: 26),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      onPressed: () => Navigator.of(context).pushNamed('/home'),
                      child: CtaLabelWithArrow(
                        t.t('startNow'),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        iconSize: 13,
                        gap: 8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text(
                t.t('howItWorks'),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5F5F5F),
                  letterSpacing: 3.0,
                ),
              ),
              const SizedBox(height: 22),
              _howItWorksItem(
                context: context,
                number: '1',
                title: t.t('captureYourSkin'),
                subtitle: t.t('clearCloseUpPhoto'),
              ),
              const Divider(height: 30, color: Color(0xFFE0E0E0)),
              _howItWorksItem(
                context: context,
                number: '2',
                title: t.t('answerQuestions'),
                subtitle: t.t('medicalHistorySymptoms'),
              ),
              const Divider(height: 30, color: Color(0xFFE0E0E0)),
              _howItWorksItem(
                context: context,
                number: '3',
                title: t.t('getYourScore'),
                subtitle: t.t('riskAndRecommendations'),
              ),
              const Divider(height: 30, color: Color(0xFFE0E0E0)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    t.t('recentScans'),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5F5F5F),
                      letterSpacing: 3.0,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      t.t('seeAll'),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _recentScanItem(
                title: t.t('leftForearm'),
                subtitle: t.t('april22'),
                score: '24',
                scoreColor: const Color(0xFF1E9D5A),
              ),
              const Divider(height: 30, color: Color(0xFFE0E0E0)),
              _recentScanItem(
                title: t.t('behindKnee'),
                subtitle: t.t('april18'),
                score: '78',
                scoreColor: const Color(0xFFC44737),
              ),
              const Divider(height: 30, color: Color(0xFFE0E0E0)),
              _recentScanItem(
                title: t.t('rightCheek'),
                subtitle: t.t('april10'),
                score: '52',
                scoreColor: const Color(0xFFB35D13),
              ),
              const Divider(height: 30, color: Color(0xFFE0E0E0)),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 66,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pushNamed('/home'),
                  child: CtaLabelWithArrow(
                    t.t('newScan'),
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                    iconSize: 15,
                    gap: 10,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _howItWorksItem({
    required BuildContext context,
    required String number,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF101010),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF8B8B8B),
                ),
              ),
            ],
          ),
        ),
        Icon(
          Icons.chevron_right_rounded,
          textDirection: Directionality.of(context),
          color: Color(0xFF9A9A9A),
          size: 30,
        ),
      ],
    );
  }

  Widget _recentScanItem({
    required String title,
    required String subtitle,
    required String score,
    required Color scoreColor,
  }) {
    return Row(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFDCDCDC)),
            color: const Color(0xFFEFEFEF),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.panorama_fish_eye_rounded,
            color: Color(0xFF6E6E6E),
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF121212),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF8B8B8B),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFEAEAEA),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: scoreColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                score,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
