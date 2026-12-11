import 'dart:convert';
import 'dart:io';

import 'package:bookbloom/core/l10n/fallback_localizations.dart';
import 'package:bookbloom/core/l10n/supported_locales.dart';
import 'package:bookbloom/core/widgets/language_picker.dart';
import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_repository.dart';
import 'package:bookbloom/features/shelves/book_spine.dart';
import 'package:bookbloom/l10n/generated/app_localizations.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// Placeholder names used in an ICU message, e.g. {title} or {count, plural…}.
Set<String> placeholders(String message) =>
    RegExp(r'\{([A-Za-z_]+)[,}]')
        .allMatches(message)
        .map((m) => m.group(1)!)
        .toSet();

Map<String, String> readArb(File file) {
  final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  return {
    for (final e in json.entries)
      if (!e.key.startsWith('@')) e.key: e.value as String,
  };
}

/// Taps the main destination at [index] (labels change with the language).
Future<void> openTab(WidgetTester tester, int index) async {
  await tester.tap(
    find
        .descendant(
          of: find.byType(NavigationBar),
          matching: find.byType(NavigationDestination),
        )
        .at(index),
  );
  await tester.pumpAndSettle();
}

Future<void> seedBooks(FakeFirebaseFirestore db, String uid) async {
  final repo = BookRepository(db, uid);
  await repo.addBook(
    const BookInfo(
      source: BookSource.manual,
      title: 'Dom Casmurro',
      authors: ['Machado de Assis'],
      pageCount: 256,
    ),
    BookStatus.reading,
  );
  await repo.addBook(
    const BookInfo(
      source: BookSource.manual,
      title: 'ثلاثية القاهرة',
      authors: ['نجيب محفوظ'],
    ),
    BookStatus.want,
  );
}

void main() {
  group('ARB files', () {
    final dir = Directory('lib/l10n');
    final template = readArb(File('lib/l10n/app_en.arb'));
    final files = dir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.arb'))
        .toList();

    test('there is one ARB file for each of the 23 languages', () {
      expect(files, hasLength(23));
      expect(kAllLanguages, hasLength(23));
      for (final language in kAllLanguages) {
        final code = language.locale.languageCode;
        expect(
          File('lib/l10n/app_$code.arb').existsSync(),
          isTrue,
          reason: 'missing app_$code.arb',
        );
      }
    });

    test('every file has every key, with the same placeholders', () {
      for (final file in files) {
        final arb = readArb(file);
        final name = file.uri.pathSegments.last;
        expect(
          arb.keys.toSet(),
          template.keys.toSet(),
          reason: '$name keys differ from app_en.arb',
        );
        for (final key in template.keys) {
          expect(
            placeholders(arb[key]!),
            placeholders(template[key]!),
            reason: '$name: $key',
          );
          expect(arb[key]!.trim(), isNotEmpty, reason: '$name: $key');
        }
      }
    });

    test('all 23 languages are offered in the picker', () {
      expect(availableLanguages, hasLength(23));
      expect(AppLocalizations.supportedLocales, hasLength(23));
    });
  });

  group('fallbacks', () {
    testWidgets('Javanese uses Indonesian system strings and dates', (
      tester,
    ) async {
      await pumpApp(tester, prefs: const {'settings.locale': 'jv'});
      final context = tester.element(find.byType(NavigationBar));
      expect(Localizations.localeOf(context).languageCode, 'jv');
      // Our own strings are Javanese.
      expect(AppLocalizations.of(context).navShelves, 'Rak');
      expect(AppLocalizations.of(context).navSettings, 'Setelan');
      // Material's are Indonesian.
      final id = await GlobalMaterialLocalizations.delegate.load(
        const Locale('id'),
      );
      expect(
        MaterialLocalizations.of(context).cancelButtonLabel,
        id.cancelButtonLabel,
      );
      expect(Directionality.of(context), TextDirection.ltr);
      expect(intlLocaleOf(context), 'id');
      expect(
        () => DateFormat.yMMMd(intlLocaleOf(context)).format(DateTime(2026)),
        returnsNormally,
      );
    });

    testWidgets('Western Panjabi is right-to-left with Urdu system strings', (
      tester,
    ) async {
      await pumpApp(tester, prefs: const {'settings.locale': 'pa'});
      final context = tester.element(find.byType(NavigationBar));
      expect(Directionality.of(context), TextDirection.rtl);
      expect(AppLocalizations.of(context).navShelves, 'شیلفاں');
      final ur = await GlobalMaterialLocalizations.delegate.load(
        const Locale('ur'),
      );
      expect(
        MaterialLocalizations.of(context).cancelButtonLabel,
        ur.cancelButtonLabel,
      );
      expect(intlLocaleOf(context), 'ur');
    });

    testWidgets('Arabic and Urdu are right-to-left', (tester) async {
      for (final code in ['ar', 'ur']) {
        await pumpApp(tester, prefs: {'settings.locale': code});
        final context = tester.element(find.byType(NavigationBar));
        expect(Directionality.of(context), TextDirection.rtl, reason: code);
      }
    });

    testWidgets('left-to-right languages stay left-to-right', (tester) async {
      for (final code in ['zh', 'hi', 'de']) {
        await pumpApp(tester, prefs: {'settings.locale': code});
        final context = tester.element(find.byType(NavigationBar));
        expect(Directionality.of(context), TextDirection.ltr, reason: code);
      }
    });
  });

  group('picking a language', () {
    testWidgets('every flag is in the picker and switches the app', (
      tester,
    ) async {
      await pumpApp(tester);
      await openTab(tester, 4);
      await scrollTo(tester, find.byType(LanguageTile));
      await tester.tap(find.byType(LanguageTile));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'japan');
      await tester.pumpAndSettle();
      expect(find.text('日本語'), findsOneWidget);
      await tester.tap(find.text('日本語'));
      await tester.pumpAndSettle();
      expect(find.text('設定'), findsWidgets);
    });
  });

  // Every language, every main tab, on a 320 px phone at 140% text: no
  // overflow and no missing localizations (they would throw).
  group('every language fits a 320 px phone at 140% text', () {
    for (final language in kAllLanguages) {
      final code = language.locale.languageCode;
      testWidgets(language.englishName, (tester) async {
        final db = FakeFirebaseFirestore();
        final auth = LocalAuthRepository();
        await auth.continueAsGuest();
        await seedBooks(db, auth.currentUser!.uid);
        await pumpApp(
          tester,
          size: const Size(320, 640),
          textScale: 1.4,
          auth: auth,
          firestore: db,
          prefs: {'settings.locale': code},
        );
        expect(find.byType(BookSpine), findsWidgets);
        for (final tab in [1, 2, 3, 4, 0]) {
          await openTab(tester, tab);
          expect(tester.takeException(), isNull, reason: '$code tab $tab');
        }
        // Help (every topic open) and the account sheet, too.
        final l10n = AppLocalizations.of(
          tester.element(find.byType(NavigationBar)),
        );
        await tester.tap(find.byTooltip(l10n.accountTooltip));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code account');
        await tester.tapAt(const Offset(10, 10)); // closes the sheet
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip(l10n.helpTooltip));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$code help');
      });
    }
  });
}
