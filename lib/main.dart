import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/categories.dart';
import 'screens/meals.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal Recipes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE66B45),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFAF6),
        textTheme: GoogleFonts.montserratTextTheme(),
        useMaterial3: true,
      ),
      home: const CategoriesScreen(),
      onGenerateRoute: (settings) {
        if (settings.name == '/meals') {
          final category = settings.arguments as String;
          return MaterialPageRoute(
            builder: (_) => MealsScreen(category: category),
          );
        }
        return null;
      },
    );
  }
}
