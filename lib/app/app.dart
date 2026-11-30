import 'package:material_ui/material_ui.dart';

import '../core/config/app_config.dart';

class OrganizadorFinancasApp extends StatelessWidget {
  const OrganizadorFinancasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.name,
      debugShowCheckedModeBanner: false,
      locale: AppConfig.locale,
      supportedLocales: const [AppConfig.locale],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      home: const Scaffold(),
    );
  }
}
