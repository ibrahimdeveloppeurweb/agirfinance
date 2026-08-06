import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'config/routes.dart';
import 'core/services/contact_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AgirTransfertApp());
}


class AgirTransfertApp extends StatefulWidget {
  const AgirTransfertApp({super.key});

  @override
  State<AgirTransfertApp> createState() => _AgirTransfertAppState();
}

class _AgirTransfertAppState extends State<AgirTransfertApp> {
  @override
  void initState() {
    super.initState();
    // Demander la permission des contacts et les charger au démarrage
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ContactService().fetchContacts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AGIR Transfert',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: AppRoutes.generateRoute,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr', 'FR'),
        Locale('en', 'US'),
      ],
    );
  }
}
