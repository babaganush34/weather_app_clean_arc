import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_app_clean_arc/data/models/weather_model.dart';

@Injectable()
class ApiService {
  final _dio = Dio();

  Future<WeatherWrapperModel> getWeather({String? cityName}) async {
    final response = await _dio.get(
      'https://api.openweathermap.org/data/2.5/weather?q=${cityName ?? 'Bishkek'}&appid=05c5ae98d1b9b372db1ffed87c8525bf&units=metric',
    );
    final data = WeatherWrapperModel.fromJson(response.data);
    return data;
  }
}
