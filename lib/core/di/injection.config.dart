// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

import '../../features/complaints/data/datasources/complaint_remote_data_source.dart'
    as _i377;
import '../../features/complaints/data/repositories/complaint_repo_impl.dart'
    as _i1009;
import '../../features/complaints/domain/repositories/complaint_repo.dart'
    as _i999;
import '../../features/complaints/domain/usecases/submit_complaint.dart'
    as _i930;
import '../../features/complaints/presentation/cubit/complaint_cubit.dart'
    as _i1061;
import '../localization/locale_cubit.dart' as _i960;
import '../manager/app_imports.dart' as _i1038;
import 'app_modules.dart' as _i110;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i1038.SharedPreferences>(
      () => appModule.preferences,
      preResolve: true,
    );
    gh.lazySingleton<_i1038.SupabaseClient>(() => appModule.supabaseClient);
    gh.lazySingleton<_i1038.AppRouter>(() => appModule.appRouter);
    gh.lazySingleton<_i377.ComplaintRemoteDataSource>(
      () => _i377.SupabaseComplaintDataSource(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i960.LocaleCubit>(
      () => _i960.LocaleCubit(gh<_i1038.SharedPreferences>()),
    );
    gh.lazySingleton<_i999.ComplaintRepo>(
      () => _i1009.ComplaintRepoImpl(gh<_i377.ComplaintRemoteDataSource>()),
    );
    gh.lazySingleton<_i930.SubmitComplaint>(
      () => _i930.SubmitComplaint(gh<_i999.ComplaintRepo>()),
    );
    gh.lazySingleton<_i1061.ComplaintCubit>(
      () => _i1061.ComplaintCubit(gh<_i1038.SubmitComplaint>()),
    );
    return this;
  }
}

class _$AppModule extends _i110.AppModule {}
