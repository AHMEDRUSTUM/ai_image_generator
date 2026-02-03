import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'Core/Theme/app_theme.dart';
import 'Features/ImageGeneration/Presentation/Screens/image_generation_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  runApp(
    // ProviderScope ضروري لعمل Riverpod
    const ProviderScope(child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yapay Zekâ Görsel Üretici',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const ImageGenerationScreen(),
    );
  }
}
