// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;

import '../../features/auth/api/data_source/remote/auth_remote_data_source_impl.dart'
    as _i321;
import '../../features/auth/data/data_source/remote/auth_remote_data_source.dart'
    as _i548;
import '../../features/auth/data/repositories/auth_repo_impl.dart' as _i662;
import '../../features/auth/domain/repositories/auth_repo.dart' as _i723;
import '../../features/auth/domain/use_case/login_use_case.dart' as _i973;
import '../../features/auth/presentation/manager/login/login_cubit.dart'
    as _i108;
import '../../features/data/data_source/remote_predict_data_source.dart'
    as _i606;
import '../../features/data/data_source/remote_predict_data_source_impl.dart'
    as _i75;
import '../../features/data/repositories/predict_repo_impl.dart' as _i654;
import '../../features/domain/repositories/predict_repo.dart' as _i700;
import '../../features/domain/use_case/use_case_last_five_adjusted.dart'
    as _i330;
import '../../features/domain/use_case/use_case_last_twenty_history.dart'
    as _i451;
import '../../features/domain/use_case/use_case_predict.dart' as _i50;
import '../../features/pages/view_model/stock_cubit.dart' as _i522;
import '../api/api_client.dart' as _i277;
import '../module/api_module.dart' as _i235;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final apiModule = _$ApiModule();
    gh.lazySingleton<_i361.BaseOptions>(() => apiModule.providerOption());
    gh.lazySingleton<_i528.PrettyDioLogger>(
      () => apiModule.providerDioLogger(),
    );
    gh.lazySingleton<_i361.Dio>(
      () => apiModule.provideDio(
        gh<_i361.BaseOptions>(),
        gh<_i528.PrettyDioLogger>(),
      ),
    );
    gh.lazySingleton<_i277.ApiClient>(
      () => apiModule.provideApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i606.RemotePredictDataSource>(
      () => _i75.RemotePredictDataSourceImpl(gh<_i277.ApiClient>()),
    );
    gh.factory<_i548.AuthRemoteDataSource>(
      () => _i321.AuthRemoteDataSourceImpl(gh<_i277.ApiClient>()),
    );
    gh.factory<_i723.AuthRepo>(
      () => _i662.AuthRepoImpl(gh<_i548.AuthRemoteDataSource>()),
    );
    gh.factory<_i973.LoginUseCase>(
      () => _i973.LoginUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i700.PredictRepo>(
      () => _i654.PredictRepoImpl(gh<_i606.RemotePredictDataSource>()),
    );
    gh.factory<_i330.UseCaseLastFiveAdjusted>(
      () => _i330.UseCaseLastFiveAdjusted(gh<_i700.PredictRepo>()),
    );
    gh.factory<_i451.UseCaseLastTwentyHistory>(
      () => _i451.UseCaseLastTwentyHistory(gh<_i700.PredictRepo>()),
    );
    gh.factory<_i50.UseCasePredict>(
      () => _i50.UseCasePredict(gh<_i700.PredictRepo>()),
    );
    gh.factory<_i522.PredictCubit>(
      () => _i522.PredictCubit(gh<_i50.UseCasePredict>()),
    );
    gh.factory<_i108.LoginCubit>(
      () => _i108.LoginCubit(gh<_i973.LoginUseCase>()),
    );
    gh.factory<_i522.StockCubit>(
      () => _i522.StockCubit(gh<_i330.UseCaseLastFiveAdjusted>()),
    );
    return this;
  }
}

class _$ApiModule extends _i235.ApiModule {}
