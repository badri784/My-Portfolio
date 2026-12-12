import 'package:flutter/material.dart';

import 'project_model.dart';

class ProjectsData {
  ProjectsData._();

  static const all = <ProjectModel>[
    ProjectModel(
        name: 'Pro Todo (AI Task & Note Manager)',
        description:
            'An offline-first task and note management application powered by Google Generative AI and speech-to-text, allowing users to capture notes via voice and automatically extract structured titles, descriptions, and due dates.',
        stack: [
          'Flutter',
          'Dart',
          'Bloc (Cubit)',
          'Hive',
          'Google Generative AI',
          'Speech-to-Text',
          'Clean Architecture',
        ],
        highlights: [
          'Voice-to-note creation using speech-to-text with dedicated state management',
          'Smart task & note extraction powered by Google Generative AI (Gemini)',
          'Offline-first local persistence using Hive database',
          'Modular feature-first architecture with custom theming and user profile management',
        ],
        icon: Icons.task_alt_rounded,
        githubUrl: 'https://github.com/badri784/Production-Todo'),
    ProjectModel(
        name: 'Pray in Time',
        description:
            'A responsive, bilingual (Arabic/English) Islamic prayer times mobile application powered by real-time GPS location. Features a live second-by-second countdown to the next prayer, native Adhan background audio & alarm services, Hijri calendar integration, and custom Material 3 themes.',
        stack: [
          'Flutter',
          'Dart',
          'Bloc (Cubit)',
          'Adhan',
          'Geolocator',
          'Android Native Services',
          'Localization (l10n)',
          'ScreenUtil',
        ],
        highlights: [
          'Real-time GPS prayer calculation (Egyptian method & Shafi madhab) with Cairo fallback coordinates',
          'Native Android background Adhan playback service, scheduled prayer alarms, and notifications',
          'Live countdown timer ticking every second alongside full daily prayer schedule & Hijri date',
          'Full Arabic and English localization with custom Emerald & Gold Material 3 dark themes',
        ],
        icon: Icons.access_time_rounded,
        githubUrl: 'https://github.com/badri784/Pray-in-time',
        downloadUrl:
            'https://apkpure.com/pray-in-time/com.ahmedsalah.pray_in_time'),
    ProjectModel(
        name: 'ChefMate',
        description:
            'A scalable recipe discovery app built on Clean Architecture, '
            'powered by TheMealDB.',
        stack: ['Flutter', 'BLoC (Cubit)', 'Dio', 'Retrofit', 'Hive', 'GetIt'],
        highlights: [
          'Type-safe REST requests with Dio, Retrofit and json_serializable',
          'Dependency injection (GetIt) and fast local storage (Hive)',
          'Custom routing and cached_network_image for smooth images',
        ],
        icon: Icons.restaurant_menu_rounded,
        githubUrl: 'https://github.com/badri784/ChefMate'),
    ProjectModel(
        name: 'Rick & Morty Explorer',
        description:
            'A fast, clean app that fetches and displays data from the '
            'Rick & Morty API.',
        stack: ['Flutter', 'BLoC (Cubit)', 'REST API'],
        highlights: [
          'Seamless pagination and real-time search',
          'Complex UI states and async data flow handled with Cubit',
        ],
        icon: Icons.travel_explore_rounded,
        githubUrl: 'https://github.com/badri784/rick_characters'),
    ProjectModel(
        name: "Mo'men",
        description:
            'A bilingual Islamic companion app with Quran reading, daily Azkar, '
            'a Qibla compass and a digital Tasbeeh counter.',
        stack: [
          'Flutter',
          'BLoC (Cubit)',
          'Geolocator',
          'Adhan',
          'SharedPreferences'
        ],
        highlights: [
          'Feature-based modular structure separating UI, logic, routing and theming',
          'GPS-based prayer times with a real-time countdown',
          'Arabic / English with dynamic dark & light themes',
        ],
        icon: Icons.mosque_outlined,
        githubUrl: 'https://github.com/badri784/My-ProJect'),
  ];
}
