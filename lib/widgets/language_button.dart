import 'package:flutter/material.dart';
import '../locale_controller.dart';

/// AppBar yoki istalgan header'ga qo'yish uchun til tanlash tugmasi.
class LanguageButton extends StatelessWidget {
  final Color color;
  const LanguageButton({super.key, this.color = const Color(0xFF2D2D7F)});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Locale>(
      icon: Icon(Icons.language, color: color),
      tooltip: 'Language',
      onSelected: (locale) => LocaleController.instance.setLocale(locale),
      itemBuilder: (context) {
        final current = LocaleController.instance.locale?.languageCode;
        return [
          _item('uz', 'O‘zbekcha', current),
          _item('ru', 'Русский', current),
          _item('en', 'English', current),
        ];
      },
    );
  }

  PopupMenuItem<Locale> _item(String code, String label, String? current) {
    final selected = code == current;
    return PopupMenuItem<Locale>(
      value: Locale(code),
      child: Row(
        children: [
          Icon(
            selected ? Icons.check : Icons.language,
            size: 18,
            color: selected ? const Color(0xFF3D3D9E) : Colors.grey,
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              color: const Color(0xFF2D2D7F),
            ),
          ),
        ],
      ),
    );
  }
}
