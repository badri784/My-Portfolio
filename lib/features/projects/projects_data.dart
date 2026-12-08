import 'package:flutter/material.dart';

import 'project_model.dart';

class ProjectsData {
  ProjectsData._();

  static const all = <ProjectModel>[
    ProjectModel(
      name: "Mo'men",
      description:
          'A bilingual Islamic companion app with Quran reading, daily Azkar, '
          'a Qibla compass and a digital Tasbeeh counter.',
      stack: ['Flutter', 'BLoC (Cubit)', 'Geolocator', 'Adhan', 'SharedPreferences'],
      highlights: [
        'Feature-based modular structure separating UI, logic, routing and theming',
        'GPS-based prayer times with a real-time countdown',
        'Arabic / English with dynamic dark & light themes',
      ],
      icon: Icons.mosque_outlined,
    ),
    ProjectModel(
      name: 'Pray in Time',
      description:
          'A GPS-based prayer times app with background Adhan alarms and '
          'a Hijri calendar.',
      stack: ['Flutter', 'BLoC (Cubit)', 'Geolocator', 'Adhan', 'Local Notifications'],
      highlights: [
        'Background Adhan scheduling with Android Alarm Manager',
        'Push notifications via Flutter Local Notifications',
        'Light / dark themes and responsive layouts',
      ],
      icon: Icons.access_time_rounded,
    ),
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
    ),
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
    ),
    ProjectModel(
      name: 'Expenses Tracker',
      description:
          'A local expense tracker with dynamic charting and a clean, '
          'intuitive interface.',
      stack: ['Flutter', 'Riverpod'],
      highlights: [
        'Streamlined state management with Riverpod',
        'Efficient local data handling',
      ],
      icon: Icons.account_balance_wallet_outlined,
    ),
  ];
}
