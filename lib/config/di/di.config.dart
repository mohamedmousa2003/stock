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
import '../../features/auth/domain/use_case/register_use_case.dart' as _i463;
import '../../features/auth/presention/manager/login/login_cubit.dart' as _i219;
import '../../features/auth/presention/manager/register/register_cubit.dart'
    as _i1022;
import '../../features/chat/data/data_source/chat_ai_data_source.dart' as _i222;
import '../../features/chat/data/data_source/chat_ai_data_source_impl.dart'
    as _i943;
import '../../features/chat/data/repo/chat_ai_repo_imple.dart' as _i734;
import '../../features/chat/domain/repo/chat_ai_repo.dart' as _i903;
import '../../features/chat/presentation/view_model/chat_view_model.dart'
    as _i830;
import '../../features/data/data_source/remote_predict_data_source.dart'
    as _i606;
import '../../features/data/data_source/remote_predict_data_source_impl.dart'
    as _i75;
import '../../features/data/data_source/remote_time_series_daily_data_source.dart'
    as _i391;
import '../../features/data/data_source/remote_time_series_daily_data_source_impl.dart'
    as _i164;
import '../../features/data/repositories/predict_repo_impl.dart' as _i654;
import '../../features/data/repositories/time_series_daily_repo_impl.dart'
    as _i129;
import '../../features/domain/repositories/predict_repo.dart' as _i700;
import '../../features/domain/repositories/time_series_daily_repo.dart'
    as _i144;
import '../../features/domain/use_case/time_series_daily_use_case.dart'
    as _i192;
import '../../features/domain/use_case/use_case_last_five_adjusted.dart'
    as _i330;
import '../../features/domain/use_case/use_case_last_twenty_history.dart'
    as _i451;
import '../../features/domain/use_case/use_case_predict.dart' as _i50;
import '../../features/favourite/pages/view_model/favourites/favourites_cubit.dart'
    as _i626;
import '../../features/news/data/data_source/data_source_new.dart' as _i452;
import '../../features/news/data/data_source/data_source_new_impl.dart' as _i89;
import '../../features/news/data/repo/repo_news_impl.dart' as _i692;
import '../../features/news/domain/repo/repo_new.dart' as _i6;
import '../../features/news/domain/use_case/use_case_new.dart' as _i377;
import '../../features/news/pages/cubit/news_detail_cubit.dart' as _i140;
import '../../features/pages/view_model/stock_cubit.dart' as _i522;
import '../../features/pages/view_model/time_series_daily/time_series_daily_cubit.dart'
    as _i236;
import '../../features/profile/api/data_sources/remote/profile_remote_data_source_impl.dart'
    as _i19;
import '../../features/profile/data/data_sources/remote/profile_remote_data_source.dart'
    as _i683;
import '../../features/profile/data/repositories/profile_repo_impl.dart'
    as _i988;
import '../../features/profile/domain/repositories/profile_repo.dart' as _i790;
import '../../features/profile/domain/use_cases/change_password_use_case.dart'
    as _i266;
import '../../features/profile/domain/use_cases/profile_use_case.dart' as _i802;
import '../../features/profile/presentation/manager/change_password_cubit/change_password_cubit.dart'
    as _i176;
import '../../features/profile/presentation/manager/update_profile/update_profile_cubit.dart'
    as _i357;
import '../api/api_client.dart' as _i277;
import '../app_services/gemini_ai_service.dart' as _i24;
import '../module/api_module.dart' as _i235;
import '../user/api/data_sources/remote/user_remote_data_source_impl.dart'
    as _i694;
import '../user/api/user_api_client/user_api_client.dart' as _i1062;
import '../user/data/data_sources/remote/user_remote_data_source.dart' as _i806;
import '../user/data/repositories/user_repo_impl.dart' as _i419;
import '../user/domain/repositories/user_repo.dart' as _i632;
import '../user/domain/use_cases/get_user_data_use_case.dart' as _i180;
import '../user/manager/user_cubit.dart' as _i720;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final apiModule = _$ApiModule();
    gh.factory<_i24.GeminiAiService>(() => _i24.GeminiAiService());
    gh.singleton<_i626.FavouritesCubit>(() => _i626.FavouritesCubit());
    gh.lazySingleton<_i361.BaseOptions>(() => apiModule.providerOption());
    gh.lazySingleton<_i528.PrettyDioLogger>(
      () => apiModule.providerDioLogger(),
    );
    gh.lazySingleton<_i222.ChatAiDataSource>(
      () => _i943.ChatAiDataSourceImpl(gh<_i24.GeminiAiService>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => apiModule.provideDio(
        gh<_i361.BaseOptions>(),
        gh<_i528.PrettyDioLogger>(),
      ),
    );
    gh.lazySingleton<_i277.AuthApiClient>(
      () => apiModule.authApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i903.ChatAiRepo>(
      () => _i734.ChatAiRepoImpl(gh<_i222.ChatAiDataSource>()),
    );
    gh.lazySingleton<_i391.RemoteTimeSeriesDailyDataSource>(
      () =>
          _i164.RemoteTimeSeriesDailyDataSourceImpl(gh<_i277.AuthApiClient>()),
    );
    gh.factory<_i683.ProfileRemoteDataSource>(
      () => _i19.ProfileRemoteDataSourceImpl(gh<_i277.AuthApiClient>()),
    );
    gh.factory<_i790.ProfileRepo>(
      () => _i988.ProfileRepoImpl(gh<_i683.ProfileRemoteDataSource>()),
    );
    gh.factory<_i452.DataSourceNew>(
      () => _i89.DataSourceNewImpl(gh<_i277.AuthApiClient>()),
    );
    gh.singleton<_i830.ChatViewModel>(
      () => _i830.ChatViewModel(gh<_i903.ChatAiRepo>()),
    );
    gh.lazySingleton<_i277.ApiClient>(
      () => apiModule.provideApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i1062.UserApiClient>(
      () => _i1062.UserApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i806.UserRemoteDataSource>(
      () => _i694.UserRemoteDataSourceImpl(gh<_i1062.UserApiClient>()),
    );
    gh.factory<_i548.AuthRemoteDataSource>(
      () => _i321.AuthRemoteDataSourceImpl(gh<_i277.AuthApiClient>()),
    );
    gh.factory<_i6.RepoNews>(
      () => _i692.RepoNewsImpl(gh<_i452.DataSourceNew>()),
    );
    gh.lazySingleton<_i144.TimeSeriesDailyRepo>(
      () => _i129.TimeSeriesDailyRepoImpl(
        gh<_i391.RemoteTimeSeriesDailyDataSource>(),
      ),
    );
    gh.factory<_i632.UserRepo>(
      () => _i419.UserRepoImpl(gh<_i806.UserRemoteDataSource>()),
    );
    gh.factory<_i266.ChangePasswordUseCase>(
      () => _i266.ChangePasswordUseCase(gh<_i790.ProfileRepo>()),
    );
    gh.factory<_i802.ProfileUseCase>(
      () => _i802.ProfileUseCase(gh<_i790.ProfileRepo>()),
    );
    gh.factory<_i723.AuthRepo>(
      () => _i662.AuthRepoImpl(gh<_i548.AuthRemoteDataSource>()),
    );
    gh.factory<_i357.UpdateProfileCubit>(
      () => _i357.UpdateProfileCubit(gh<_i802.ProfileUseCase>()),
    );
    gh.factory<_i192.TimeSeriesDailyUseCase>(
      () => _i192.TimeSeriesDailyUseCase(gh<_i144.TimeSeriesDailyRepo>()),
    );
    gh.factory<_i180.GetUserDataUseCase>(
      () => _i180.GetUserDataUseCase(gh<_i632.UserRepo>()),
    );
    gh.factory<_i973.LoginUseCase>(
      () => _i973.LoginUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i606.RemotePredictDataSource>(
      () => _i75.RemotePredictDataSourceImpl(gh<_i277.ApiClient>()),
    );
    gh.factory<_i377.UseCaseNew>(() => _i377.UseCaseNew(gh<_i6.RepoNews>()));
    gh.factory<_i219.LoginCubit>(
      () => _i219.LoginCubit(gh<_i973.LoginUseCase>()),
    );
    gh.factory<_i176.ChangePasswordCubit>(
      () => _i176.ChangePasswordCubit(gh<_i266.ChangePasswordUseCase>()),
    );
    gh.factory<_i236.TimeSeriesDailyCubit>(
      () => _i236.TimeSeriesDailyCubit(gh<_i192.TimeSeriesDailyUseCase>()),
    );
    gh.lazySingleton<_i720.UserCubit>(
      () => _i720.UserCubit(gh<_i180.GetUserDataUseCase>()),
    );
    gh.factory<_i463.RegisterUseCase>(
      () => _i463.RegisterUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i1022.RegisterCubit>(
      () => _i1022.RegisterCubit(gh<_i463.RegisterUseCase>()),
    );
    gh.factory<_i700.PredictRepo>(
      () => _i654.PredictRepoImpl(gh<_i606.RemotePredictDataSource>()),
    );
    gh.factory<_i140.NewsCubit>(() => _i140.NewsCubit(gh<_i377.UseCaseNew>()));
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
    gh.factory<_i522.StockCubit>(
      () => _i522.StockCubit(gh<_i330.UseCaseLastFiveAdjusted>()),
    );
    return this;
  }
}

class _$ApiModule extends _i235.ApiModule {}
