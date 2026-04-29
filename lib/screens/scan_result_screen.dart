import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class ScanResultScreen extends StatelessWidget {
  const ScanResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final result = args?['result'] as Map<String, dynamic>? ?? const {};
    final riskScore = _asInt(result['risk_score'], 72);
    final confidence = _asInt(result['confidence'], 68);
    final condition = (result['condition'] as String?) ?? 'eczema';
    final causes = _asStringList(result['causes']);
    final recommendations = _asStringList(result['recommendations']);
    final riskMeta = _riskMeta(riskScore, t);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
                            borderRadius: BorderRadius.circular(14)),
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
                    t.t('scanResult'),
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  const LanguageSwitcherButton(),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.t('flareRiskNext14Days'),
                      style: TextStyle(
                        color: Color(0xFF8D8D8D),
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '$riskScore',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 72,
                            height: 0.95,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Text(
                            '%',
                            style: TextStyle(
                              color: Color(0xFFBCBCBC),
                              fontSize: 46,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 17, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF232323),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, color: riskMeta.color, size: 10),
                          const SizedBox(width: 8),
                          Text(
                            riskMeta.label,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                t.t('possibleConditions'),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5F5F5F),
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 14),
              _conditionBar(
                name: '${condition[0].toUpperCase()}${condition.substring(1)}',
                value: confidence / 100,
                percentLabel: '$confidence%',
              ),
              const SizedBox(height: 24),
              Text(
                t.t('likelyCauses'),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5F5F5F),
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 12),
              ...causes.map(
                (cause) => _causeItem(
                  cause,
                  t.t('fromQuestionnaireApi'),
                  'MED',
                  const Color(0xFFF8EDC8),
                  const Color(0xFF926C10),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                t.t('recommendedActions'),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5F5F5F),
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 12),
              ...recommendations.asMap().entries.map(
                    (entry) => _actionItem('${entry.key + 1}', entry.value),
                  ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF2C2C2C)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {},
                      child: Text(
                        t.t('share'),
                        style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFF1B1B1B),
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {},
                      child: Text(
                        t.t('saveResult'),
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _conditionBar({
    required String name,
    required double value,
    required String percentLabel,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(name,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w500)),
              const Spacer(),
              Text(percentLabel,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 4,
              backgroundColor: const Color(0xFFDCDCDC),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.black),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFE1E1E1)),
        ],
      ),
    );
  }

  Widget _causeItem(
      String title, String subtitle, String level, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5))),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFEDEDED),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.panorama_fish_eye_rounded,
                color: Color(0xFF565656)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 14, color: Color(0xFF8D8D8D))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              level,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: fg,
                  letterSpacing: 1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionItem(String number, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              number,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                  fontSize: 18, height: 1.35, color: Color(0xFF222222)),
            ),
          ),
        ],
      ),
    );
  }

  int _asInt(dynamic value, int fallback) {
    if (value is int) return value;
    if (value is double) return value.round();
    if (value is String) return int.tryParse(value) ?? fallback;
    return fallback;
  }

  List<String> _asStringList(dynamic value) {
    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }
    return <String>[];
  }

  _RiskMeta _riskMeta(int riskScore, AppLocalizations t) {
    if (riskScore < 35) {
      return _RiskMeta(t.t('lowRisk'), const Color(0xFF31C467));
    }
    if (riskScore < 70) {
      return _RiskMeta(t.t('mediumRisk'), const Color(0xFFF3C64E));
    }
    return _RiskMeta(t.t('highRisk'), const Color(0xFFDB4D4D));
  }
}

class _RiskMeta {
  const _RiskMeta(this.label, this.color);

  final String label;
  final Color color;
}
