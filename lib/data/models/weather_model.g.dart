// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherModel _$WeatherModelFromJson(Map<String, dynamic> json) =>
    WeatherModel(json['description'] as String);

Map<String, dynamic> _$WeatherModelToJson(WeatherModel instance) =>
    <String, dynamic>{'description': instance.description};

MainModel _$MainModelFromJson(Map<String, dynamic> json) => MainModel(
  (json['temp'] as num).toDouble(),
  (json['feels_like'] as num).toDouble(),
);

Map<String, dynamic> _$MainModelToJson(MainModel instance) => <String, dynamic>{
  'temp': instance.temp,
  'feels_like': instance.feels_like,
};

WeatherWrapperModel _$WeatherWrapperModelFromJson(Map<String, dynamic> json) =>
    WeatherWrapperModel(
      (json['weather'] as List<dynamic>)
          .map((e) => WeatherModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      MainModel.fromJson(json['main'] as Map<String, dynamic>),
      json['name'] as String,
    );

Map<String, dynamic> _$WeatherWrapperModelToJson(
  WeatherWrapperModel instance,
) => <String, dynamic>{
  'weather': instance.weather,
  'main': instance.main,
  'name': instance.name,
};
