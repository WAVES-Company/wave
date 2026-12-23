/// App UI locales (ISO 639-1), A–Z by English name.
class WaveLocales {
  WaveLocales._();

  static const List<(String code, String nativeLabel)> all = [
    ('ar', 'العربية'),
    ('be', 'Беларуская'),
    ('zh', '中文'),
    ('nl', 'Nederlands'),
    ('en', 'English'),
    ('fr', 'Français'),
    ('de', 'Deutsch'),
    ('hi', 'हिन्दी'),
    ('id', 'Bahasa Indonesia'),
    ('it', 'Italiano'),
    ('ja', '日本語'),
    ('kk', 'Қазақша'),
    ('ko', '한국어'),
    ('pl', 'Polski'),
    ('pt', 'Português'),
    ('ru', 'Русский'),
    ('es', 'Español'),
    ('sv', 'Svenska'),
    ('th', 'ไทย'),
    ('tr', 'Türkçe'),
    ('uk', 'Українська'),
    ('vi', 'Tiếng Việt'),
  ];

  static const Set<String> codes = {
    'ar',
    'be',
    'zh',
    'nl',
    'en',
    'fr',
    'de',
    'hi',
    'id',
    'it',
    'ja',
    'kk',
    'ko',
    'pl',
    'pt',
    'ru',
    'es',
    'sv',
    'th',
    'tr',
    'uk',
    'vi',
  };

  /// English / native names → ISO code for AI & loose input.
  static const Map<String, String> aliases = {
    'ar': 'ar',
    'arabic': 'ar',
    'be': 'be',
    'belarusian': 'be',
    'belorussian': 'be',
    'zh': 'zh',
    'zh-cn': 'zh',
    'zh_cn': 'zh',
    'chinese': 'zh',
    'simplified chinese': 'zh',
    'nl': 'nl',
    'dutch': 'nl',
    'en': 'en',
    'english': 'en',
    'fr': 'fr',
    'french': 'fr',
    'de': 'de',
    'german': 'de',
    'hi': 'hi',
    'hindi': 'hi',
    'id': 'id',
    'indonesian': 'id',
    'bahasa': 'id',
    'bahasa indonesia': 'id',
    'it': 'it',
    'italian': 'it',
    'ja': 'ja',
    'japanese': 'ja',
    'kk': 'kk',
    'kazakh': 'kk',
    'ko': 'ko',
    'korean': 'ko',
    'pl': 'pl',
    'polish': 'pl',
    'pt': 'pt',
    'pt-br': 'pt',
    'pt_br': 'pt',
    'portuguese': 'pt',
    'brazilian portuguese': 'pt',
    'ru': 'ru',
    'russian': 'ru',
    'es': 'es',
    'spanish': 'es',
    'sv': 'sv',
    'swedish': 'sv',
    'th': 'th',
    'thai': 'th',
    'tr': 'tr',
    'turkish': 'tr',
    'uk': 'uk',
    'ukrainian': 'uk',
    'vi': 'vi',
    'vietnamese': 'vi',
  };

  static String? normalize(String? raw) {
    if (raw == null) return null;
    final key = raw.trim().toLowerCase().replaceAll('_', '-');
    if (key.isEmpty) return null;
    if (aliases.containsKey(key)) return aliases[key];
    // zh-Hans → zh
    final primary = key.split('-').first;
    if (codes.contains(primary)) return primary;
    return aliases[primary];
  }

  static bool isSupported(String? code) =>
      code != null && codes.contains(code);

  static String get codesCsv => codes.join(', ');
}
