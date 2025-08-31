import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:places/screens/places.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final ColorScheme colorScheme = ColorScheme.fromSeed(
  seedColor: const Color(0xFF6750A4),
  background: const Color.fromARGB(255,57,47,68),
  brightness: Brightness.dark,
);

void main() {
  runApp(ProviderScope(child: const Places()));
}

class Places extends ConsumerWidget {
  const Places({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title :'Places',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: colorScheme.background,
        textTheme: GoogleFonts.latoTextTheme().copyWith(
          titleSmall: GoogleFonts.lato(fontWeight: FontWeight.bold),
          titleMedium: GoogleFonts.lato(fontWeight: FontWeight.bold),
          titleLarge: GoogleFonts.lato(fontWeight: FontWeight.bold),
        ),
      ),
      home: const PlacesScr(),
    );
  }
}

