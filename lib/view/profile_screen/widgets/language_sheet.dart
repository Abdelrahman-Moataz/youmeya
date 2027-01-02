import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../controllers/locale_controller.dart';
import '../../../l10n/l10n.dart';

/// The Change Language control in Profile.
///
/// Picking a language applies it straight away (including the right-to-left
/// layout for Arabic) and remembers the choice for the next launch.
Future<void> showLanguageSheet(BuildContext context) async {
  final controller = Get.find<LocaleController>();
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) {
      final t = sheetContext.l10n;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                t.languageTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
            _LanguageTile(
              label: t.english,
              code: 'en',
              selected: controller.languageCode.value == 'en',
              onTap: () async {
                await controller.change('en');
                Get.back();
              },
            ),
            _LanguageTile(
              label: t.arabic,
              code: 'ar',
              selected: controller.languageCode.value == 'ar',
              onTap: () async {
                await controller.change('ar');
                Get.back();
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      );
    },
  );
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.label,
    required this.code,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String code;
  final bool selected;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(label, style: const TextStyle(fontSize: 16)),
      trailing: selected
          ? const Icon(Icons.check_circle, color: Colors.green)
          : const Icon(Icons.circle_outlined, color: Colors.black26),
    );
  }
}
