import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String LANGUAGE_CODE = 'languagecode';

const String ENGLISH = 'en';
const String INDONESIA ='in';


Future<Locale> setLocale(String languageCode) async{
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString(LANGUAGE_CODE, languageCode);
  return _locale(languageCode);
}
Future<Locale> getLocale() async{
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String languageCode = prefs.getString(LANGUAGE_CODE)?? ENGLISH;

  return _locale(languageCode);
}

Locale _locale(String languageCode){
  switch (languageCode){
    case ENGLISH:
      return Locale(ENGLISH,'US');
    case INDONESIA:
      return Locale(INDONESIA,'ID');
    default:
      return Locale(ENGLISH, 'US');
  }
}
AppLocalizations translation(BuildContext context ){
  return AppLocalizations.of(context)!;
}