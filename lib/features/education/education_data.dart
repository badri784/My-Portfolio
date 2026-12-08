class Certification {
  const Certification({
    required this.title,
    required this.issuer,
    required this.description,
  });

  final String title;
  final String issuer;
  final String description;
}

class LanguageLevel {
  const LanguageLevel(this.name, this.level);
  final String name;
  final String level;
}

class EducationData {
  EducationData._();

  static const degree = 'Autotronics Technology Program';
  static const university = 'New Cairo University · Faculty of Technology';
  static const graduation = 'Graduation · June 2026';

  static const certifications = <Certification>[
    Certification(
      title: 'Employability Skills Track',
      issuer: 'Certificate available upon request',
      description:
          'Communication, teamwork, problem-solving, time management and '
          'leadership.',
    ),
    Certification(
      title: 'Diploma in Professional and Personal Skills',
      issuer: 'Thank Unlimited – inGoal Courses',
      description:
          'Communication, teamwork, problem-solving, time management, '
          'leadership and continuous learning.',
    ),
  ];

  static const languages = <LanguageLevel>[
    LanguageLevel('Arabic', 'Native'),
    LanguageLevel('English', 'Good'),
  ];
}
