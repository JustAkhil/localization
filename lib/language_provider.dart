import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  final List<Map<String,dynamic>> languages = [
    {"name": "English", "locale": "en"},
    {"name": "Hindi", "locale": "hi"},
    {"name": "Spanish", "locale":"es"},
  ];
  Locale _selectedLocale = Locale("en");
  Locale get selectedLocale => _selectedLocale;
  loadLanguage()async{
    SharedPreferences preferences=await SharedPreferences.getInstance();
    String language=preferences.getString("langCode")??"en";
    _selectedLocale=Locale(language);
    notifyListeners();
  }
  Future<void> changeLanguage({required String languageCode})async{
    _selectedLocale = Locale(languageCode);
    SharedPreferences preferences=await SharedPreferences.getInstance();
    preferences.setString("langCode",languageCode);
    notifyListeners();
  }
}
