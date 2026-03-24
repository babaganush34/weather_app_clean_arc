import 'package:json_annotation/json_annotation.dart';

part 'weather_model.g.dart';

@JsonSerializable()
class WeatherModel {
  final String description;

  WeatherModel(this.description);

  factory WeatherModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherModelFromJson(json);
}

@JsonSerializable()
class MainModel {
  final double temp;
  final double feels_like;

  MainModel(this.temp, this.feels_like);

  factory MainModel.fromJson(Map<String, dynamic> json) =>
      _$MainModelFromJson(json);
}

@JsonSerializable()
class WeatherWrapperModel {
  final List<WeatherModel> weather;
  final MainModel main;
  final String name;

  WeatherWrapperModel(this.weather, this.main, this.name);

  factory WeatherWrapperModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherWrapperModelFromJson(json);
}
