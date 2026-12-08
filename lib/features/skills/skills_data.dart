class SkillGroup {
  const SkillGroup(this.title, this.items);
  final String title;
  final List<String> items;
}

class SkillsData {
  SkillsData._();

  static const groups = <SkillGroup>[
    SkillGroup('Languages', ['Dart', 'C++']),
    SkillGroup('Frameworks & Tools', ['Flutter', 'Firebase', 'Git', 'GitHub']),
    SkillGroup('State Management', ['Bloc (Cubit)', 'Riverpod']),
    SkillGroup('Architecture', [
      'Clean Architecture',
      'Feature-based Modular',
      'Dependency Injection (GetIt)',
    ]),
    SkillGroup('Networking & Storage', [
      'REST APIs',
      'Dio',
      'Retrofit',
      'json_serializable',
      'Hive',
      'SharedPreferences',
    ]),
    SkillGroup('UI & Platform', [
      'flutter_screenutil',
      'Google Fonts',
      'cached_network_image',
      'Geolocator',
      'Adhan',
      'Local Notifications',
      'intl / ARB',
    ]),
  ];

  static const softSkills = [
    'Effective Communication',
    'Problem Solving',
    'Time Management',
    'Teamwork & Collaboration',
    'Continuous Learning',
  ];
}
