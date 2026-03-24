import 'package:flutter/material.dart';
import 'package:weather_app_clean_arc/di/inject_module.dart';
import 'package:weather_app_clean_arc/presentation/cubit/weather_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage>
    with SingleTickerProviderStateMixin {
  final cubit = getIt<WeatherCubit>()..getWeather();
  final weatherController = TextEditingController();
  bool _showSearch = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  final List<Map<String, dynamic>> _weekDays = [
    {'day': 'Пн', 'icon': '☀️', 'high': 17, 'low': 4},
    {'day': 'Вт', 'icon': '⛅', 'high': 17, 'low': 8},
    {'day': 'Ср', 'icon': '🌤', 'high': 19, 'low': 8},
    {'day': 'Чт', 'icon': '🌥', 'high': 18, 'low': 5},
    {'day': 'Пт', 'icon': '🌧', 'high': 14, 'low': 6},
    {'day': 'Сб', 'icon': '🌦', 'high': 13, 'low': 7},
  ];

  final List<Map<String, dynamic>> _hourly = [
    {'time': '9:00', 'icon': '☁️', 'temp': 7, 'rain': 0, 'wind': 11.1},
    {'time': '10:00', 'icon': '⛅', 'temp': 10, 'rain': 0, 'wind': 11.1},
    {'time': '11:00', 'icon': '☀️', 'temp': 12, 'rain': 0, 'wind': 13.0},
    {'time': '12:00', 'icon': '☀️', 'temp': 13, 'rain': 0, 'wind': 12.0},
    {'time': '13:00', 'icon': '🌤', 'temp': 14, 'rain': 5, 'wind': 10.5},
    {'time': '14:00', 'icon': '⛅', 'temp': 15, 'rain': 10, 'wind': 9.8},
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();
  }

  @override
  void dispose() {
    weatherController.dispose();
    _animController.dispose();
    super.dispose();
  }

  String _getWeatherIcon(String description) {
    final d = description.toLowerCase();
    if (d.contains('clear')) return '☀️';
    if (d.contains('few cloud')) return '🌤';
    if (d.contains('scattered cloud')) return '⛅';
    if (d.contains('cloud')) return '🌥';
    if (d.contains('rain') || d.contains('drizzle')) return '🌧';
    if (d.contains('thunder')) return '⛈';
    if (d.contains('snow')) return '❄️';
    if (d.contains('mist') || d.contains('fog')) return '🌫';
    return '🌤';
  }

  String _capitalize(String s) =>
      s.isNotEmpty ? s[0].toUpperCase() + s.substring(1) : s;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B3E),
      body: BlocBuilder<WeatherCubit, WeatherState>(
        bloc: cubit,
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white54),
            );
          }

          if (state.wrapper == null) {
            return const Center(
              child: Text(
                'Нет данных',
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
            );
          }

          final wrapper = state.wrapper!;
          final description = wrapper.weather.first.description;
          final temp = wrapper.main.temp.round();
          final icon = _getWeatherIcon(description);

          _animController.forward(from: 0);

          return FadeTransition(
            opacity: _fadeAnim,
            child: SafeArea(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.menu, color: Colors.white70),
                            onPressed: () {},
                          ),
                          const Spacer(),
                          if (_showSearch)
                            SizedBox(
                              width: 200,
                              child: TextField(
                                controller: weatherController,
                                autofocus: true,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                                cursorColor: Colors.white,
                                decoration: InputDecoration(
                                  hintText: 'Введите город...',
                                  hintStyle: const TextStyle(
                                    color: Colors.white38,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.08),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                onSubmitted: (val) {
                                  if (val.trim().isNotEmpty) {
                                    cubit.getWeather(cityName: val.trim());
                                  }
                                  setState(() => _showSearch = false);
                                  weatherController.clear();
                                },
                              ),
                            ),
                          IconButton(
                            icon: Icon(
                              _showSearch ? Icons.check : Icons.search,
                              color: Colors.white70,
                            ),
                            onPressed: () {
                              if (_showSearch) {
                                final city = weatherController.text.trim();
                                if (city.isNotEmpty) {
                                  cubit.getWeather(cityName: city);
                                }
                                weatherController.clear();
                              }
                              setState(() => _showSearch = !_showSearch);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          wrapper.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Center(
                        child: Text(icon, style: const TextStyle(fontSize: 96)),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$temp°',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 80,
                                fontWeight: FontWeight.w200,
                                height: 1,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Padding(
                              padding: const EdgeInsets.only(top: 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${temp + 8}°',
                                    style: const TextStyle(
                                      color: Colors.white60,
                                      fontSize: 18,
                                    ),
                                  ),
                                  Text(
                                    '${temp - 4}°',
                                    style: const TextStyle(
                                      color: Colors.white38,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6, bottom: 24),
                      child: Center(
                        child: Text(
                          _capitalize(description),
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 16,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 16,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: _weekDays.map((d) {
                            final isToday = d['day'] == 'Пн';
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  d['day'],
                                  style: TextStyle(
                                    color: isToday
                                        ? Colors.white
                                        : Colors.white54,
                                    fontSize: 13,
                                    fontWeight: isToday
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  d['icon'],
                                  style: const TextStyle(fontSize: 22),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${d['high']}°',
                                  style: TextStyle(
                                    color: isToday
                                        ? Colors.white
                                        : Colors.white70,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${d['low']}°',
                                  style: const TextStyle(
                                    color: Colors.white38,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(24, 24, 24, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Понедельник, 2 июня',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Обновлено 2 мин назад',
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final h = _hourly[index];
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.08),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 52,
                                child: Text(
                                  h['time'],
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              Text(
                                h['icon'],
                                style: const TextStyle(fontSize: 22),
                              ),
                              const SizedBox(width: 12),
                              SizedBox(
                                width: 36,
                                child: Text(
                                  '${h['temp']}°',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              SizedBox(
                                width: 36,
                                child: Text(
                                  '${h['rain']}%',
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(
                                    color: Colors.white38,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.air,
                                    color: Colors.white38,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${h['wind']} km/h',
                                    style: const TextStyle(
                                      color: Colors.white38,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }, childCount: _hourly.length),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 32)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
