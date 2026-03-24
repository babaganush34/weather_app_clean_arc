import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_app_clean_arc/core/error/failure.dart';
import 'package:weather_app_clean_arc/core/usecase/usecase.dart';
import 'package:weather_app_clean_arc/data/models/weather_model.dart';
import 'package:weather_app_clean_arc/domain/repository/weather_repository.dart';

@lazySingleton
class GetWeatherUsecase implements Usecase<WeatherWrapperModel, String?> {
  final WeatherRepository repository;

  GetWeatherUsecase(this.repository);

  @override
  Future<Either<Failure, WeatherWrapperModel>> call(params) {
    return repository.getWeather(cityName: params);
  }
}
