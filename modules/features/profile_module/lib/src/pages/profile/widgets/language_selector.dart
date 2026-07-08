import 'package:app/core/global_providers/locale/global_locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/third_parties.dart' hide Column;

class LanguageSelectorWithAutoClose extends ConsumerWidget {
  const LanguageSelectorWithAutoClose({
    super.key,
    required this.onLanguageSelected,
  });

  final VoidCallback onLanguageSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(globalLocaleProvider);

    return RadioGroup<LocaleTranslationOption>(
      groupValue: currentLocale,
      onChanged: (value) async {
        if (value != null) {
          await ref.read(globalLocaleProvider.notifier).changeLocale(value);

          Future.delayed(const Duration(milliseconds: 100), onLanguageSelected);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: LocaleTranslationOption.values.map((locale) {
          return RadioListTile<LocaleTranslationOption>(
            title: Text(_getLanguageName(locale)),
            value: locale,
            selected: currentLocale == locale,
          );
        }).toList(),
      ),
    );
  }

  String _getLanguageName(LocaleTranslationOption locale) {
    return switch (locale) {
      LocaleTranslationOption.id => 'Bahasa Indonesia',
      LocaleTranslationOption.en => 'English',
    };
  }
}
