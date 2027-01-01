import 'package:flutter_test/flutter_test.dart';
import 'package:legend_complaint_form/core/manager/app_imports.dart';
import 'package:legend_complaint_form/features/complaints/data/repositories/complaint_repo_impl.dart';

import '../../load_app_font.dart';
import 'fake_complaint_data_source.dart';

void main() {
  late FakeComplaintDataSource source;
  late LocaleCubit locale;

  setUpAll(loadAppFont);

  Future<void> openForm(WidgetTester tester, {String? savedLanguage}) async {
    tester.view.physicalSize = const Size(1440, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    source = FakeComplaintDataSource();
    SharedPreferences.setMockInitialValues({'language': ?savedLanguage});
    locale = LocaleCubit(await SharedPreferences.getInstance());
    addTearDown(locale.close);
    getIt.registerFactory(
      () => ComplaintCubit(SubmitComplaint(ComplaintRepoImpl(source))),
    );
    addTearDown(getIt.reset);
    final router = AppRouter(bookingEnabled: false).config();
    await tester.pumpWidget(
      BlocProvider.value(
        value: locale,
        child: ScreenUtilInit(
          designSize: const Size(1440, 1024),
          builder: (_, _) => BlocBuilder<LocaleCubit, Locale>(
            builder: (_, language) => MaterialApp.router(
              routerConfig: router,
              locale: language,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              theme: ThemeData(fontFamily: 'IBMPlexSansArabic'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder textField(String label) => find.descendant(
    of: find.byWidgetPredicate((w) => w is TextFieldBlock && w.label == label),
    matching: find.byType(TextFormField),
  );

  Future<void> choose(WidgetTester tester, String label, String option) async {
    await tester.tap(
      find.byWidgetPredicate((w) => w is DropdownField && w.label == label),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(option).last);
    await tester.pumpAndSettle();
  }

  Future<void> fillForm(WidgetTester tester) async {
    await tester.enterText(textField('اسم ولي الأمر بالكامل'), 'Parent');
    await tester.enterText(textField('رقم الهاتف للتواصل'), '01012345678');
    await tester.enterText(textField('اسم الطفل'), 'Child');
    await tester.enterText(
      textField('تفاصيل الشكوى أو الملاحظة بالتفصيل'),
      'Details',
    );
    await choose(tester, 'الفصل أو المرحلة الدراسية', 'KG 1');
    await choose(tester, 'ما نوع الشكوى؟', 'باص');
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(find.byType(SubmitButton));
    await tester.pumpAndSettle();
  }

  testWidgets('an empty form shows errors and sends nothing', (tester) async {
    await openForm(tester);
    await submit(tester);

    expect(find.text('هذا الحقل مطلوب'), findsNWidgets(4));
    expect(find.text('يرجى الاختيار'), findsNWidgets(2));
    expect(source.sent, isEmpty);
  });

  testWidgets('the agreement is required before sending', (tester) async {
    await openForm(tester);
    await fillForm(tester);
    await submit(tester);
    expect(source.sent, isEmpty);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await submit(tester);

    expect(source.sent.single, containsPair('parent_name', 'Parent'));
    expect(source.sent.single, containsPair('parent_phone', '01012345678'));
    expect(source.sent.single, containsPair('classroom', 'KG 1'));
    expect(source.sent.single, containsPair('complaint_type', 'باص'));
    expect(find.byType(SuccessPanel), findsOneWidget);
  });

  for (final language in ['ar', 'en']) {
    testWidgets('a second complaint starts clean and sends ($language)', (
      tester,
    ) async {
      await openForm(tester, savedLanguage: language);
      final l10n = lookupAppLocalizations(Locale(language));

      Future<void> fillRequired(String name, String stage, String type) async {
        await tester.enterText(textField(l10n.parentNameLabel), name);
        await tester.enterText(textField(l10n.phoneLabel), '01012345678');
        await tester.enterText(textField(l10n.childNameLabel), 'Child');
        await tester.enterText(textField(l10n.detailsLabel), 'Details');
        await choose(tester, l10n.classroomLabel, stage);
        await choose(tester, l10n.complaintTypeLabel, type);
      }

      // Fill every field, so that anything left over is noticed.
      await fillRequired('First', 'KG 1', l10n.typeBus);
      await choose(tester, l10n.contactLabel, l10n.contactCall);
      await choose(tester, l10n.calledBeforeLabel, l10n.yes);
      await tester.enterText(textField(l10n.desiredActionLabel), 'Action');
      await tester.enterText(textField(l10n.additionalNotesLabel), 'Notes');
      await tester.tap(find.text(l10n.incidentDateHint));
      await tester.pumpAndSettle();
      await tester.tap(
        find
            .descendant(
              of: find.byType(DatePickerDialog),
              matching: find.byType(TextButton),
            )
            .last,
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.incidentDateHint), findsNothing);
      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();
      await submit(tester);
      expect(source.sent, hasLength(1));

      await tester.tap(find.text(l10n.sendAnotherComplaint));
      await tester.pumpAndSettle();

      expect(find.byType(SuccessPanel), findsNothing);
      final fields = tester.widgetList<EditableText>(find.byType(EditableText));
      expect(fields, hasLength(6));
      expect(fields.map((field) => field.controller.text), everyElement(''));
      expect(find.text('KG 1'), findsNothing);
      expect(find.text(l10n.typeBus), findsNothing);
      expect(find.text(l10n.contactAny), findsOneWidget);
      expect(find.text(l10n.no), findsOneWidget);
      expect(find.text(l10n.incidentDateHint), findsOneWidget);
      expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
      expect(find.text(l10n.requiredField), findsNothing);

      // The agreement is needed again.
      await fillRequired('Second', 'KG 2', l10n.typeOther);
      await submit(tester);
      expect(source.sent, hasLength(1));

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();
      await submit(tester);

      expect(source.sent, hasLength(2));
      expect(source.sent.last, containsPair('parent_name', 'Second'));
      expect(source.sent.last, containsPair('classroom', 'KG 2'));
      expect(source.sent.last, containsPair('complaint_type', 'اخرى'));
      expect(source.sent.last, containsPair('called_before', false));
      expect(
        source.sent.last,
        containsPair('contact_preference', AppConstants.contactPreference[0]),
      );
      expect(find.byType(SuccessPanel), findsOneWidget);
    });
  }

  testWidgets('a failed send keeps the answers', (tester) async {
    await openForm(tester);
    await fillForm(tester);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    source.fails = true;
    await submit(tester);

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.byType(SuccessPanel), findsNothing);
    expect(find.text('Details'), findsOneWidget);
  });

  for (final language in ['ar', 'en']) {
    testWidgets(
      'the spam limit is explained and keeps the answers ($language)',
      (tester) async {
        await openForm(tester, savedLanguage: language);
        final l10n = lookupAppLocalizations(Locale(language));
        await tester.enterText(textField(l10n.parentNameLabel), 'Parent');
        await tester.enterText(textField(l10n.phoneLabel), '01012345678');
        await tester.enterText(textField(l10n.childNameLabel), 'Child');
        await tester.enterText(textField(l10n.detailsLabel), 'Details');
        await choose(tester, l10n.classroomLabel, 'KG 1');
        await choose(tester, l10n.complaintTypeLabel, l10n.typeBus);
        await tester.tap(find.byType(Checkbox));
        await tester.pumpAndSettle();
        source.tooMany = true;
        await submit(tester);

        expect(find.text(l10n.tooManyComplaints), findsOneWidget);
        expect(find.text(l10n.sendFailed), findsNothing);
        expect(find.text('Details'), findsOneWidget);

        source.tooMany = false;
        await submit(tester);
        expect(source.sent, hasLength(1));
        expect(find.byType(SuccessPanel), findsOneWidget);
      },
    );
  }

  testWidgets(
    'switching to English keeps the answers and saves Arabic values',
    (tester) async {
      await openForm(tester);
      await tester.enterText(textField('اسم ولي الأمر بالكامل'), 'Parent');
      await submit(tester);
      expect(find.text('هذا الحقل مطلوب'), findsNWidgets(3));

      await tester.tap(find.byType(LanguageButton));
      await tester.pumpAndSettle();

      expect(find.text('Parent complaint or feedback form'), findsOneWidget);
      expect(find.text('Parent'), findsOneWidget);
      expect(find.text('This field is required'), findsNWidgets(3));
      expect(find.text('هذا الحقل مطلوب'), findsNothing);
      expect(
        Directionality.of(tester.element(find.byType(ComplaintsForm))),
        TextDirection.ltr,
      );

      await tester.enterText(textField('Contact phone number'), '01012345678');
      await tester.enterText(textField("Child's name"), 'Child');
      await tester.enterText(
        textField('Complaint or feedback in detail'),
        'Details',
      );
      await choose(tester, 'Class or stage', 'KG 2');
      await choose(
        tester,
        'What is the complaint about?',
        'Child safety or mistreatment',
      );
      await choose(tester, 'Preferred way to contact you', 'Direct phone call');
      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();
      await submit(tester);

      expect(source.sent.single, containsPair('classroom', 'KG 2'));
      expect(
        source.sent.single,
        containsPair('complaint_type', 'سلامة الطفل او إساءة معاملة'),
      );
      expect(
        source.sent.single,
        containsPair('contact_preference', 'اتصال هاتفي مباشر'),
      );
      expect(find.text('Your complaint has been registered'), findsOneWidget);
    },
  );

  testWidgets('the chosen language is remembered', (tester) async {
    await openForm(tester, savedLanguage: 'en');
    expect(find.text('Parent complaint or feedback form'), findsOneWidget);

    await tester.tap(find.byType(LanguageButton));
    await tester.pumpAndSettle();
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('language'), 'ar');
  });
}
