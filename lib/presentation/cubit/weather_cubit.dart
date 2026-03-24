import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_app_clean_arc/data/models/weather_model.dart';
import 'package:weather_app_clean_arc/domain/usecases/get_weather_usecase.dart';

part 'weather_state.dart';

@Injectable()
class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherUsecase _getWeatherUsecase;

  WeatherCubit(GetWeatherUsecase getWeatherUsecase)
    : _getWeatherUsecase = getWeatherUsecase,
      super(WeatherState());

  void getWeather({String? cityName}) async {
    emit(state.copyWith(isLoading: true));
    final result = await _getWeatherUsecase.call(cityName);
    result.fold(
      (e) => emit(state.copyWith(isLoading: false, error: true)),
      (response) => emit(
        state.copyWith(isLoading: false, error: false, wrapper: response),
      ),
    );
  }
}
