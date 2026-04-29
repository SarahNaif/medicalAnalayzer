import 'dart:io';

import 'package:flutter/material.dart';

import '../data/medical_history_questions.dart';
import '../l10n/app_localizations.dart';
import '../widgets/cta_label_with_arrow.dart';
import '../services/api_service.dart';

class MedicalHistoryScreen extends StatefulWidget {
  const MedicalHistoryScreen({super.key});

  @override
  State<MedicalHistoryScreen> createState() => _MedicalHistoryScreenState();
}

class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
  final Map<String, dynamic> _answers = {};
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    for (final question in medicalHistoryQuestions) {
      switch (question.type) {
        case QuestionType.multiSelect:
          _answers[question.id] = <String>{};
          break;
        case QuestionType.singleSelect:
          _answers[question.id] = null;
          break;
        case QuestionType.slider:
          _answers[question.id] = question.initialValue;
          break;
      }
    }
  }

  bool _isAnswered(MedicalHistoryQuestion question) {
    final value = _answers[question.id];
    switch (question.type) {
      case QuestionType.multiSelect:
        return (value as Set<String>).isNotEmpty;
      case QuestionType.singleSelect:
        return value != null;
      case QuestionType.slider:
        return true;
    }
  }

  int get _answeredCount {
    var count = 0;
    for (final question in medicalHistoryQuestions) {
      if (_isAnswered(question)) count++;
    }
    return count;
  }

  Future<void> _submitAnswers() async {
    final t = AppLocalizations.of(context);
    final imageFile = ModalRoute.of(context)?.settings.arguments as File?;
    if (imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.t('noScanImageFound'))),
      );
      return;
    }

    final questionnaire = _buildQuestionnairePayload();
    setState(() => _isSubmitting = true);

    try {
      final result = await ApiService.predict(imageFile, questionnaire);
      if (!mounted) return;
      Navigator.of(context).pushNamed(
        '/scan-result',
        arguments: {
          'result': result,
          'questionnaire': questionnaire,
        },
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${t.t('failedAnalyze')}: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Map<String, dynamic> _buildQuestionnairePayload() {
    return {
      for (final entry in _answers.entries)
        entry.key: entry.value is Set<String>
            ? (entry.value as Set<String>).toList()
            : entry.value,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final progress = _answeredCount / medicalHistoryQuestions.length;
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
                    t.t('medicalHistory'),
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  const LanguageSwitcherButton(),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        minHeight: 5,
                        value: progress,
                        backgroundColor: const Color(0xFFE6E6E6),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '$_answeredCount / ${medicalHistoryQuestions.length}',
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ...medicalHistoryQuestions.asMap().entries.map((entry) {
                final index = entry.key;
                final question = entry.value;
                return Padding(
                  padding: EdgeInsets.only(
                      bottom: index == medicalHistoryQuestions.length - 1
                          ? 18
                          : 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.questionTitle(question.id, question.title),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      if (question.subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          t.questionSubtitle(question.id, question.subtitle),
                          style: const TextStyle(
                              fontSize: 16, color: Color(0xFF8C8C8C)),
                        ),
                      ],
                      const SizedBox(height: 14),
                      _buildQuestionBody(question),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 66,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22)),
                  ),
                  onPressed: _isSubmitting ? null : _submitAnswers,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : CtaLabelWithArrow(
                          t.t('analyzeNow'),
                          textStyle: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                          iconSize: 15,
                          gap: 10,
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionBody(MedicalHistoryQuestion question) {
    final t = AppLocalizations.of(context);
    switch (question.type) {
      case QuestionType.multiSelect:
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: question.options.map((option) {
            final selected =
                (_answers[question.id] as Set<String>).contains(option);
            return FilterChip(
              label: Text(t.questionOption(question.id, option)),
              selected: selected,
              onSelected: (_) {
                setState(() {
                  final current = _answers[question.id] as Set<String>;
                  if (selected) {
                    current.remove(option);
                  } else {
                    current.add(option);
                  }
                });
              },
              showCheckmark: false,
              side: BorderSide(
                  color: selected ? Colors.black : const Color(0xFFDADADA)),
              backgroundColor: const Color(0xFFF2F2F2),
              selectedColor: Colors.black,
              labelStyle: TextStyle(
                color: selected ? Colors.white : const Color(0xFF222222),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999)),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            );
          }).toList(),
        );
      case QuestionType.singleSelect:
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: question.options.map((option) {
            final selected = _answers[question.id] == option;
            return ChoiceChip(
              label: Text(t.questionOption(question.id, option)),
              selected: selected,
              onSelected: (_) => setState(() => _answers[question.id] = option),
              showCheckmark: false,
              side: BorderSide(
                  color: selected ? Colors.black : const Color(0xFFDADADA)),
              backgroundColor: const Color(0xFFF2F2F2),
              selectedColor: Colors.black,
              labelStyle: TextStyle(
                color: selected ? Colors.white : const Color(0xFF222222),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999)),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            );
          }).toList(),
        );
      case QuestionType.slider:
        final value =
            (_answers[question.id] as double?) ?? question.initialValue;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F7),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE1E1E1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    t.t('current'),
                    style: TextStyle(fontSize: 14, color: Color(0xFF9A9A9A)),
                  ),
                  const Spacer(),
                  Text(
                    value.toStringAsFixed(1),
                    style: const TextStyle(
                        fontSize: 26, fontWeight: FontWeight.w700),
                  ),
                  const Text(
                    ' / 10',
                    style: TextStyle(fontSize: 20, color: Color(0xFF8B8B8B)),
                  ),
                ],
              ),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: Colors.black,
                  inactiveTrackColor: const Color(0xFFE0E0E0),
                  thumbColor: Colors.black,
                  overlayColor: Colors.black12,
                ),
                child: Slider(
                  min: question.min,
                  max: question.max,
                  value: value,
                  onChanged: (newValue) =>
                      setState(() => _answers[question.id] = newValue),
                ),
              ),
            ],
          ),
        );
    }
  }
}
