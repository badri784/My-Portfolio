import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants/app_info.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/home/home_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: ThemeProvider(
        initTheme: AppTheme.light(),
        duration: const Duration(milliseconds: 500),
        builder: (context, myTheme) {
          return MaterialApp(
            title: '${AppInfo.name} — ${AppInfo.role}',
            debugShowCheckedModeBanner: false,
            theme: myTheme,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
