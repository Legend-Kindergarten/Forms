import '../manager/app_imports.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependency(String env) => getIt.init(environment: env);

abstract class InjectionEnv {
  static const String dev = 'dev';
}
