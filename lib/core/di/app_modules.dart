import '../manager/app_imports.dart';

@module
abstract class AppModule {
  @lazySingleton
  SupabaseClient get supabaseClient => Supabase.instance.client;

  @lazySingleton
  AppRouter get appRouter => AppRouter();

  @preResolve
  Future<SharedPreferences> get preferences => SharedPreferences.getInstance();
}
