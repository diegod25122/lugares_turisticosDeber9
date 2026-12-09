import 'package:material_ui/material_ui.dart';

import 'pantallas/sitios_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Sitios turísticos del Ecuador';
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B4F8A)),
      ),
      home: const SitiosPage(title: appTitle),
    );
  }
}
