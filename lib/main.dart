import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/router/router.dart';
import 'core/theme/colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for persistence
  await Hive.initFlutter();
  await Hive.openBox('settings');
  await Hive.openBox('progress');

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Peblo StoryQuest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: PipColors.purple,
          primary: PipColors.purple,
          secondary: PipColors.yellow,
          surface: PipColors.backgroundGradient[0],
        ),
        scaffoldBackgroundColor: PipColors.backgroundGradient[0],
      ),
      routerConfig: router,
    );
  }
}
