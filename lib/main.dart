import 'package:flutter/material.dart';
import 'package:to_do/widgets/to_dos.dart';

final kColorScheme = ColorScheme.fromSeed(
  // Green 400
  seedColor: const Color.fromRGBO(76, 175, 80, 1),
  brightness: Brightness.light,
);
final kDarkColorScheme = ColorScheme.fromSeed(
  // Pine green (#2D6A4F)
  seedColor: const Color.fromRGBO(45, 106, 79, 1),
  brightness: Brightness.dark,
);
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: kDarkColorScheme,
        cardTheme: CardThemeData().copyWith(
          color: kDarkColorScheme.secondaryContainer,
          margin: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        ),
        bottomSheetTheme: BottomSheetThemeData().copyWith(
          showDragHandle: true,
          dragHandleColor: kDarkColorScheme.inverseSurface,
          modalBarrierColor: kDarkColorScheme.onPrimary.withAlpha(90),
        ),

        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            backgroundColor: kDarkColorScheme.primaryContainer,
            foregroundColor: kDarkColorScheme.onPrimaryContainer,
          ),
        ),
      ),
      theme: ThemeData().copyWith(
        colorScheme: kColorScheme,
        appBarTheme: AppBarTheme().copyWith(
          backgroundColor: kColorScheme.onSecondary,
          foregroundColor: kColorScheme.primaryContainer,
        ),

        cardTheme: CardThemeData().copyWith(
          color: kColorScheme.secondaryContainer,
          margin: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            backgroundColor: kColorScheme.primaryContainer,
          ),
        ),
        textTheme: ThemeData().textTheme.copyWith(
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: kColorScheme.onSecondaryContainer,
          ),
        ),
        bottomSheetTheme: BottomSheetThemeData().copyWith(
          showDragHandle: true,
          dragHandleColor: kColorScheme.onSecondaryContainer,
          modalBarrierColor: kColorScheme.onPrimaryContainer.withAlpha(190),
        ),
      ),
      home: ToDos(),
    );
  }
}
