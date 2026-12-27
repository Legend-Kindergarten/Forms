import '../manager/app_imports.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter   {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: ComplaintRoute.page,
          path: '/Complaints/',
        ),

        AutoRoute(
          page: BookingRoute.page,
          path: '/Booking/',
          initial: true,
        ),
      ];
}