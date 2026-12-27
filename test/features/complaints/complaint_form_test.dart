import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:legend_complaint_form/core/manager/app_imports.dart';
import 'package:legend_complaint_form/features/complaints/data/repositories/complaint_repo_impl.dart';

import 'fake_complaint_data_source.dart';

void main() {
  late FakeComplaintDataSource source;
  late LocaleCubit locale;

  // The default test font is much wider than the real one.
  setUpAll(() async {
    final font = FontLoader('IBMPlexSansArabic')
      ..addFont(rootBundle.load('assets/fonts/IBMPlexSansArabic-Regular.ttf'));
    await font.load();
  });

  Future<void> openForm(WidgetTester tester, {String? savedLanguage}) async {
    tester.view.physicalSize = const Size(1440, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    source = FakeComplaintDataSource();
    SharedPreferences.setMockInitialValues({'language': ?savedLanguage});
    locale = LocaleCubit(await SharedPreferences.getInstance());
    addTearDown(locale.close);
    final router = AppRouter(bookingEnabled: false).config();
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: locale),
          BlocProvider(
            create: (_) =>
                ComplaintCubit(SubmitComplaint(ComplaintRepoImpl(source))),
          ),
        ],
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
