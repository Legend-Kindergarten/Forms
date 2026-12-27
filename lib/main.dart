import 'core/manager/app_imports.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependency(InjectionEnv.dev);

  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabaseAnonKey,
  );

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<LocaleCubit>()),
        BlocProvider(create: (context) => getIt<ComplaintCubit>()),
      ],
      child: const LegendComplaintsApp(),
    ),
  );
}

class LegendComplaintsApp extends StatefulWidget {
  const LegendComplaintsApp({super.key});

  @override
  State<LegendComplaintsApp> createState() => _LegendComplaintsAppState();
}

class _LegendComplaintsAppState extends State<LegendComplaintsApp> {
  // Created once, so switching language keeps the current page.
  final _routerConfig = getIt<AppRouter>().config();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp.router(
        routerConfig: _routerConfig,
        locale: context.watch<LocaleCubit>().state,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        title: 'Legend Kindergarten',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryContainer,
            primary: AppColors.primaryContainer,
            secondary: AppColors.secondaryContainer,
            surface: AppColors.surface,
            error: AppColors.error,
          ),
          fontFamily: "IBMPlexSansArabic",
        ),
      ),
    );
  }
}
