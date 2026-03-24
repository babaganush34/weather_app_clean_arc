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

import '../data/datasources/api_service.dart' as _i630;
import '../data/repository/weather_repository_impl.dart' as _i100;
import '../domain/repository/weather_repository.dart' as _i594;
import '../domain/usecases/get_weather_usecase.dart' as _i542;
import '../presentation/cubit/weather_cubit.dart' as _i865;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i630.ApiService>(() => _i630.ApiService());
    gh.lazySingleton<_i594.WeatherRepository>(
      () => _i100.WeatherRepositoryImpl(gh<_i630.ApiService>()),
    );
    gh.lazySingleton<_i542.GetWeatherUsecase>(
      () => _i542.GetWeatherUsecase(gh<_i594.WeatherRepository>()),
    );
    gh.factory<_i865.WeatherCubit>(
      () => _i865.WeatherCubit(gh<_i542.GetWeatherUsecase>()),
    );
    return this;
  }
}
