import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_app_clean_arc/core/error/failure.dart';
import 'package:weather_app_clean_arc/data/datasources/api_service.dart';
import 'package:weather_app_clean_arc/data/models/weather_model.dart';
import 'package:weather_app_clean_arc/domain/repository/weather_repository.dart';

@LazySingleton(as: WeatherRepository)
class WeatherRepositoryImpl extends WeatherRepository {
  final ApiService apiService;

  WeatherRepositoryImpl(this.apiService);

  @override
  Future<Either<Failure, WeatherWrapperModel>> getWeather({
    String? cityName,
  }) async {
    try {
      final list = await apiService.getWeather(cityName: cityName);
      return Right(list);
    } on DioException catch (e) {
      return Left(
        ServerFailure(message: e.response?.data['message'] ?? 'Server error'),
      );
    } catch (e, s) {
      print(e);
      print(s);
      return Left(UnimplementedFailure(message: e.toString()));
    }
  }
}
