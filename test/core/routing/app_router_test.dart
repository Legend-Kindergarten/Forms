import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:legend_complaint_form/core/manager/app_imports.dart';
import 'package:legend_complaint_form/features/complaints/data/repositories/complaint_repo_impl.dart';

import '../../features/complaints/fake_complaint_data_source.dart';
import '../../load_app_font.dart';

void main() {
  setUpAll(loadAppFont);

  String? tabTitle;

  /// Opens [link] the way a browser does.
  Future<void> openLink(
    WidgetTester tester,
    String link, {
    required bool bookingEnabled,
  }) async {
    tester.view.physicalSize = const Size(1440, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.defaultRouteNameTestValue = link;
    addTearDown(tester.platformDispatcher.clearDefaultRouteNameTestValue);

    tabTitle = null;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'SystemChrome.setApplicationSwitcherDescription') {
          tabTitle = (call.arguments as Map)['label'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    getIt.registerFactory(
      () => ComplaintCubit(
        SubmitComplaint(ComplaintRepoImpl(FakeComplaintDataSource())),
      ),
    );
    addTearDown(getIt.reset);
    SharedPreferences.setMockInitialValues({});
    final locale = LocaleCubit(await SharedPreferences.getInstance());
    addTearDown(locale.close);

    final router = AppRouter(bookingEnabled: bookingEnabled).config();
    await tester.pumpWidget(
      BlocProvider.value(
        value: locale,
        child: ScreenUtilInit(
          designSize: const Size(1440, 1024),
          builder: (_, _) => MaterialApp.router(
            routerConfig: router,
            locale: const Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: ThemeData(fontFamily: 'IBMPlexSansArabic'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  const complaints = (ComplaintScreen, 'Legend | Complaints Form');
  const booking = (BookingScreen, 'Legend | Booking Form');

  for (final (link, bookingEnabled, (screen, title)) in [
    ('/', false, complaints),
    ('/Complaints', false, complaints),
    ('/Booking', false, complaints),
    ('/unknown', false, complaints),
    ('/', true, booking),
    ('/Complaints', true, complaints),
    ('/Booking', true, booking),
    ('/unknown', true, booking),
  ]) {
    testWidgets(
      '$link opens $screen when booking is ${bookingEnabled ? 'on' : 'off'}',
      (tester) async {
        await openLink(tester, link, bookingEnabled: bookingEnabled);

        expect(find.byType(screen), findsOneWidget);
        expect(find.byType(FormPageLayout), findsOneWidget);
        expect(tabTitle, title);
      },
    );
  }

  testWidgets('the tab title follows the form when going back', (tester) async {
    await openLink(tester, '/Booking', bookingEnabled: true);
    await tester.binding.handlePushRoute('/Complaints');
    await tester.pumpAndSettle();
    expect(find.byType(ComplaintScreen), findsOneWidget);
    expect(tabTitle, complaints.$2);

    await tester.binding.handlePushRoute('/Booking');
    await tester.pumpAndSettle();
    expect(find.byType(BookingScreen), findsOneWidget);
    expect(tabTitle, booking.$2);
  });
}
