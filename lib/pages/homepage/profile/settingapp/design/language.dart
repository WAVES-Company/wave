import 'package:flutter/material.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/l10n/supported_locales.dart';
import 'package:wave/main.dart';
import 'package:wave/storage/secure.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLang = Localizations.localeOf(context).languageCode;
    final languages = WaveLocales.all;
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            Center(
              child: Text(
                S.of(context).lngv,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 80),
            Container(
              constraints: const BoxConstraints(
                minHeight: 125,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(34),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).shadowColor,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  for (var i = 0; i < languages.length; i++) ...[
                    if (i == 0) const SizedBox(height: 20),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () async {
                        final code = languages[i].$1;
                        await SecureStorageService.saveLanguage(code);
                        localeNotifier.value = Locale(code);
                      },
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              languages[i].$2,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                          currentLang == languages[i].$1
                              ? const Icon(Icons.check, size: 20)
                              : const SizedBox(),
                        ],
                      ),
                    ),
                    if (i < languages.length - 1) ...[
                      const SizedBox(height: 10),
                      Divider(
                        color: Colors.grey.withOpacity(0.4),
                        thickness: 1,
                      ),
                      const SizedBox(height: 10),
                    ],
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// this code was written by WAVES
