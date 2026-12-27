import '../manager/app_imports.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter({this.bookingEnabled = AppConstants.bookingEnabled});

  static const String complaintsPath = '/Complaints';
  static const String bookingPath = '/Booking';

  final bool bookingEnabled;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: ComplaintRoute.page,
      path: complaintsPath,
      initial: !bookingEnabled,
    ),
    if (bookingEnabled)
      AutoRoute(page: BookingRoute.page, path: bookingPath, initial: true),

    // Unknown links, and the booking link while it is hidden.
    RedirectRoute(
      path: '*',
      redirectTo: bookingEnabled ? bookingPath : complaintsPath,
    ),
  ];
}
