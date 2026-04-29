enum QuestionType { multiSelect, singleSelect, slider }

class MedicalHistoryQuestion {
  const MedicalHistoryQuestion({
    required this.id,
    required this.title,
    this.subtitle,
    required this.type,
    this.options = const [],
    this.min = 0,
    this.max = 10,
    this.initialValue = 5,
  });

  final String id;
  final String title;
  final String? subtitle;
  final QuestionType type;
  final List<String> options;
  final double min;
  final double max;
  final double initialValue;
}

const List<MedicalHistoryQuestion> medicalHistoryQuestions = [
  MedicalHistoryQuestion(
    id: 'diagnoses',
    title: 'Previous skin diagnoses',
    subtitle: 'Select all that apply',
    type: QuestionType.multiSelect,
    options: ['Eczema', 'Psoriasis', 'Rosacea', 'Contact dermatitis', 'None'],
  ),
  MedicalHistoryQuestion(
    id: 'symptoms',
    title: 'Current symptoms',
    subtitle: 'Select all that apply',
    type: QuestionType.multiSelect,
    options: ['Itching', 'Burning', 'Tightness', 'Dryness', 'Tingling'],
  ),
  MedicalHistoryQuestion(
    id: 'stress',
    title: 'Stress level (last 2 weeks)',
    subtitle: 'Current',
    type: QuestionType.slider,
    min: 0,
    max: 10,
    initialValue: 6.5,
  ),
  MedicalHistoryQuestion(
    id: 'duration',
    title: 'How long has this issue been present?',
    subtitle: 'Choose one option',
    type: QuestionType.singleSelect,
    options: ['Less than 1 week', '1-4 weeks', '1-6 months', 'More than 6 months'],
  ),
  MedicalHistoryQuestion(
    id: 'trigger',
    title: 'Recent triggers',
    subtitle: 'Choose one option',
    type: QuestionType.singleSelect,
    options: ['New product', 'Weather change', 'Stress', 'Unknown'],
  ),
];
