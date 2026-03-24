part of 'weather_cubit.dart';

class WeatherState {
  final bool isLoading;
  final bool? error;
  final WeatherWrapperModel? wrapper;

  WeatherState({this.isLoading = false, this.error, this.wrapper});

  WeatherState copyWith({
    bool? isLoading,
    bool? error,
    WeatherWrapperModel? wrapper,
  }) {
    return WeatherState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      wrapper: wrapper ?? this.wrapper,
    );
  }
}
