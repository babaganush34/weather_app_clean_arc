import 'package:dartz/dartz.dart';
import 'package:weather_app_clean_arc/core/error/failure.dart';
import 'package:weather_app_clean_arc/data/models/weather_model.dart';

abstract class WeatherRepository {
  Future<Either<Failure, WeatherWrapperModel>> getWeather({String? cityName});
}
