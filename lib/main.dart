import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:localization/language_provider.dart';
import 'package:localization/login_page.dart';
import 'package:provider/provider.dart';

import 'generated/app_localizations.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  LanguageProvider languageProvider=LanguageProvider();
  await languageProvider.loadLanguage();
  runApp(
    ChangeNotifierProvider(create: (_) => languageProvider, child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      supportedLocales: const [Locale("en"), Locale("hi"), Locale("es")],
      locale: context.watch<LanguageProvider>().selectedLocale,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: LoginPage(),
    );
  }
}
