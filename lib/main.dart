import 'package:flutter/material.dart';
import 'package:expense_tracker/widgets/expenses.dart';
// import 'package:flutter/services.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 18, 14, 235),
);

// 💎 Vibrant, Glowy Bluish Dark Theme
final kDarkColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: const Color(0xFF2196F3), // Electric Blue
  secondary: const Color(0xFF42A5F5), // Lighter Blue Accent
  surface: const Color(0xFF1B263B),
);

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations(
  //   [
  //     DeviceOrientation.portraitUp,
  //   ]
  // ).then((fn) {
    runApp(
      MaterialApp(
        theme: ThemeData().copyWith(
          colorScheme: kColorScheme,
          appBarTheme: AppBarTheme().copyWith(
            backgroundColor: kColorScheme.onPrimaryContainer,
            foregroundColor: kColorScheme.primaryContainer,
            titleTextStyle: TextStyle(fontSize: 21),
          ),
          cardTheme: CardThemeData().copyWith(
            color: kColorScheme.secondaryContainer,
            margin: EdgeInsets.all(10),
            elevation: 10,
            shadowColor: kColorScheme.onPrimaryContainer,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorScheme.primaryContainer,
            ),
          ),
          textTheme: ThemeData().textTheme.copyWith(
            titleLarge: TextStyle(
              fontWeight: FontWeight.bold,
              color: kColorScheme.onSecondaryContainer,
              fontSize: 17,
            ),
          ),
        ),

        darkTheme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kDarkColorScheme.background,
          colorScheme: kDarkColorScheme,

          appBarTheme: AppBarTheme(
            backgroundColor: kDarkColorScheme.surface,
            foregroundColor: kDarkColorScheme.onPrimaryContainer,
            elevation: 4,
            titleTextStyle: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            iconTheme: const IconThemeData(color: Colors.white),
          ),

          cardTheme: CardThemeData().copyWith(
            color: kDarkColorScheme.secondaryContainer.withOpacity(0.5),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            elevation: 12,
            shadowColor: Colors.blueAccent.withOpacity(0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kDarkColorScheme.primaryContainer.withOpacity(0.85),
              foregroundColor: Colors.white,
              elevation: 8,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
          ),

          textTheme: ThemeData.dark().textTheme.copyWith(
            titleLarge: TextStyle(
              fontWeight: FontWeight.bold,
              color: kDarkColorScheme.onSecondaryContainer,
              fontSize: 20,
            ),
            bodyMedium: TextStyle(
              color: kDarkColorScheme.onSurface.withOpacity(0.9),
            ),
            labelLarge: TextStyle(
              color: kDarkColorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),

          dialogTheme: DialogThemeData().copyWith(
            backgroundColor: kDarkColorScheme.surface.withOpacity(0.9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            titleTextStyle: TextStyle(
              color: kDarkColorScheme.onSurface,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            contentTextStyle: TextStyle(
              color: kDarkColorScheme.onSurface.withOpacity(0.8),
            ),
          ),
        ),
        themeMode: ThemeMode.system,
        home: Expenses(),
      ),
    );
  // });
}
