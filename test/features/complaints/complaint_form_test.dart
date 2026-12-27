// ignore_for_file: deprecated_member_use

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:legend_complaint_form/core/manager/app_imports.dart';
import 'package:legend_complaint_form/features/complaints/data/repositories/complaint_repo_impl.dart';

import 'fake_complaint_data_source.dart';

void main() {
  late FakeComplaintDataSource source;

  // The default test font is much wider than the real one.
  setUpAll(() async {
    final font = FontLoader('IBMPlexSansArabic')
      ..addFont(rootBundle.load('assets/fonts/IBMPlexSansArabic-Regular.ttf'));
    await font.load();
  });

  Future<void> openForm(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    source = FakeComplaintDataSource();
    final router = AppRouter(bookingEnabled: false);
    await tester.pumpWidget(
      BlocProvider(
        create: (_) =>
            ComplaintCubit(SubmitComplaint(ComplaintRepoImpl(source))),
        child: ScreenUtilInit(
          designSize: const Size(1440, 1024),
          builder: (_, _) => MaterialApp.router(
            routerConfig: router.config(),
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            theme: ThemeData(fontFamily: 'IBMPlexSansArabic'),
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
}
