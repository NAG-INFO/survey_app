import 'dart:convert' as convert;
import 'dart:ui';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LocalizationService extends Translations {

  // We need to change configuration based on localization
  final fallbackLocale = const Locale('ta', 'IN');
  final localizations = <String, Map<String, String>>{};
  String localeStringKey = "ta_IN";
  @override
  Map<String, Map<String, String>> get keys => localizations;

  Future<LocalizationService> init() async {

    var file = await _getJsonFile('lib/assets/string_files/tamil_strings.json');
    if (file != null) {
      localizations.putIfAbsent(localeStringKey, () => Map<String, String>.from(file));
      print('file loaded: $localizations');
    } else {
      print('file not loaded');
    }
    return this;
  }

  Future<dynamic> _getJsonFile(String path) async {
    try {
      final resFile = await rootBundle.loadString(path);
      print('File loaded: $path');
      return convert.jsonDecode(resFile);
    } catch (e) {
      print('Error loading file $path: $e');
      return null;
    }
  }
}



