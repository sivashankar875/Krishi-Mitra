import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'weather_service.dart';
import 'location_service.dart';

class LightningAlertScreen extends StatefulWidget {
  const LightningAlertScreen({super.key});

  @override
  State<LightningAlertScreen> createState() => _LightningAlertScreenState();
}

class _LightningAlertScreenState extends State<LightningAlertScreen> {
  bool _loading = true;
  String? _error;
  CurrentWeather? _current;
  List<DailyForecast> _forecast = [];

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

  bool get _stormToday => _current?.condition == 'Thunderstorm';

  List<DailyForecast> get _upcomingStorms =>
      _forecast.where((d) => d.condition == 'Thunderstorm').toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgLight,
      appBar: AppBar(
        backgroundColor: kBgLight,
        elevation: 0,
        foregroundColor: kTextDark,
        title: const Text(
          "Lightning Alert",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: SafeArea(
        child: _loading
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: kPrimaryGreen),
                    SizedBox(height: 16),
                    Text(
                      "Checking storm risk...",
                      style: TextStyle(fontSize: 13, color: kTextMuted),
                    ),
                  ],
                ),
              )
            : _error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: kTextMuted),
                      ),
                    ),
                  )
                : _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: _stormToday ? kPriceRed : kPrimaryGreenDark,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              Text(_stormToday ? "⛈️" : "✅", style: const TextStyle(fontSize: 52)),
              const SizedBox(height: 10),
              Text(
                _stormToday ? "Thunderstorm Risk Today" : "No Storm Risk Today",
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _stormToday
                    ? "Avoid open fields. Move livestock and equipment to shelter."
                    : "Safe to continue regular outdoor field work.",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13.5, color: Colors.white, height: 1.4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          "Upcoming Storm Risk (5 days)",
          style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, color: kTextDark),
        ),
        const SizedBox(height: 12),
        if (_upcomingStorms.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kLine),
            ),
            child: const Row(
              children: [
                Icon(Icons.check_circle_outline, color: kPrimaryGreenDark, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "No thunderstorms forecast in the next 5 days.",
                    style: TextStyle(fontSize: 13.5, color: kTextMuted),
                  ),
                ),
              ],
            ),
          )
        else
          ..._upcomingStorms.map((day) => _StormRow(day: day)),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kTintGrain,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Lightning Safety Tips",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: kTextDark),
              ),
              SizedBox(height: 8),
              _SafetyTip(text: "Move away from open fields and tall isolated trees."),
              _SafetyTip(text: "Avoid carrying metal tools (sickles, ploughs) outdoors."),
              _SafetyTip(text: "Take shelter in a solid building, not a tin shed."),
              _SafetyTip(text: "Wait 30 minutes after the last thunder before going back out."),
            ],
          ),
        ),
      ],
    );
  }
}

class _SafetyTip extends StatelessWidget {
  final String text;
  const _SafetyTip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(color: kPrimaryGreenDark)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: kTextMuted, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _StormRow extends StatelessWidget {
  final DailyForecast day;
  const _StormRow({required this.day});

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kPriceRed.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          const Text("⛈️", style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _weekdays[day.date.weekday - 1],
              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
            ),
          ),
          Text(
            "Storm expected",
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: kPriceRed),
          ),
        ],
      ),
    );
  }
}
