import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'weather_service.dart';
import 'location_service.dart';

/// Real Weather screen — fetches live data from OpenWeatherMap based on
/// the device's GPS location.
///
/// PERFORMANCE NOTE: current weather + forecast are fetched in parallel
/// with Future.wait() instead of one after another. On a slow connection
/// (or Chrome's web location API, which is slower than a real phone's
/// GPS), this roughly halves the wait before the screen appears.
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  bool _loading = true;
  String? _error;
  CurrentWeather? _current;
  List<DailyForecast> _forecast = [];
  bool _usingFallbackLocation = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final loc = await LocationService.getCurrentLocation();
      _usingFallbackLocation = loc.isFallback;

      // Run both API calls at the same time instead of one after another.
      final results = await Future.wait([
        WeatherService.getCurrentWeather(lat: loc.lat, lon: loc.lon),
        WeatherService.getForecast(lat: loc.lat, lon: loc.lon),
      ]);

      final current = results[0] as CurrentWeather;
      final forecast = results[1] as List<DailyForecast>;

      if (!mounted) return;
      setState(() {
        _current = current;
        _forecast = forecast;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgLight,
      appBar: AppBar(
        backgroundColor: kBgLight,
        elevation: 0,
        foregroundColor: kTextDark,
        title: const Text(
          "Weather",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
        actions: [
          IconButton(
            onPressed: _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: _loading
            ? const _LoadingState()
            : _error != null
                ? _ErrorState(message: _error!, onRetry: _load)
                : _WeatherContent(
                    current: _current!,
                    forecast: _forecast,
                    usingFallbackLocation: _usingFallbackLocation,
                  ),
      ),
    );
  }
}

/// Shows a spinner with an explanatory message instead of a bare spinner,
/// so a multi-second wait (location + network) doesn't feel broken.
class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: kPrimaryGreen),
          SizedBox(height: 16),
          Text(
            "Getting your location and weather...",
            style: TextStyle(fontSize: 13, color: kTextMuted),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("⚠️", style: TextStyle(fontSize: 44)),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: kTextMuted, height: 1.5),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryGreen,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Text("Try Again", style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  final CurrentWeather current;
  final List<DailyForecast> forecast;
  final bool usingFallbackLocation;

  const _WeatherContent({
    required this.current,
    required this.forecast,
    required this.usingFallbackLocation,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        if (usingFallbackLocation)
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: kTintGrain,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: kTextMuted),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Location access unavailable — showing weather for a "
                    "default location. Enable location for your area's "
                    "weather.",
                    style: TextStyle(fontSize: 12, color: kTextMuted, height: 1.4),
                  ),
                ),
              ],
            ),
          ),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: kPrimaryGreenDark,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.white70),
                  const SizedBox(width: 4),
                  Text(
                    current.cityName,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                weatherEmoji(current.condition),
                style: const TextStyle(fontSize: 64),
              ),
              Text(
                "${current.tempC.round()}°C",
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              Text(
                current.description[0].toUpperCase() +
                    current.description.substring(1),
                style: const TextStyle(fontSize: 15, color: Colors.white70),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _StatChip(
                    icon: Icons.water_drop_outlined,
                    label: "Humidity",
                    value: "${current.humidity}%",
                  ),
                  _StatChip(
                    icon: Icons.air,
                    label: "Wind",
                    value: "${current.windSpeedMs.toStringAsFixed(1)} m/s",
                  ),
                  _StatChip(
                    icon: Icons.umbrella_outlined,
                    label: "Rain chance",
                    value: "${current.rainChancePercent}%",
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        _FarmingTip(current: current),

        const SizedBox(height: 22),

        const Text(
          "5-Day Forecast",
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
            color: kTextDark,
          ),
        ),
        const SizedBox(height: 12),

        ...forecast.map((day) => _ForecastRow(day: day)),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatChip({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.white70),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.white60),
        ),
      ],
    );
  }
}

class _FarmingTip extends StatelessWidget {
  final CurrentWeather current;
  const _FarmingTip({required this.current});

  String get _tip {
    if (current.rainChancePercent >= 70) {
      return "High chance of rain — hold off on spraying pesticides "
          "or fertilizer today; it'll wash off.";
    }
    if (current.tempC >= 35) {
      return "High temperature today — irrigate early morning or "
          "evening to reduce water loss to evaporation.";
    }
    if (current.humidity >= 80) {
      return "High humidity — watch for fungal disease risk on leafy crops.";
    }
    return "Conditions look favorable for regular field work today.";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kLightGreenTint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("🌾", style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _tip,
              style: const TextStyle(
                fontSize: 13,
                color: kPrimaryGreenDark,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ForecastRow extends StatelessWidget {
  final DailyForecast day;
  const _ForecastRow({required this.day});

  static const _weekdays = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kLine),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            child: Text(
              _weekdays[day.date.weekday - 1],
              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
            ),
          ),
          Text(weatherEmoji(day.condition), style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              day.condition,
              style: const TextStyle(fontSize: 13, color: kTextMuted),
            ),
          ),
          Text(
            "${day.tempC.round()}°C",
            style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
