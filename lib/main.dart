import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const WeatherUI());

class WeatherUI extends StatelessWidget {
  const WeatherUI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather UI',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorSchemeSeed: const Color(0xFF6B6BFF),
        brightness: Brightness.dark,
      ),
      home: const WeatherHome(),
    );
  }
}

class WeatherHome extends StatelessWidget {
  const WeatherHome({super.key});

  @override
  Widget build(BuildContext context) {
    final days = const [
      DayForecast('Mon', 19, CupertinoIcons.cloud_rain),
      DayForecast('Tue', 18, CupertinoIcons.cloud_bolt_rain),
      DayForecast('Wed', 18, CupertinoIcons.cloud_rain),
      DayForecast('Thu', 19, CupertinoIcons.cloud_drizzle),
      DayForecast('Fri', 22, CupertinoIcons.sun_max),
      DayForecast('Sat', 24, CupertinoIcons.cloud_sun),
      DayForecast('Sun', 23, CupertinoIcons.cloud_sun_rain),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1F244B), Color(0xFF3C2D73), Color(0xFF5A2E8A)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _TopBar(),
                const SizedBox(height: 18),
                const _LocationHeader(
                  location: 'North America',
                  max: 24,
                  min: 18,
                ),
                const SizedBox(height: 24),
                const Text(
                  '7-Days Forecasts',
                  style: TextStyle(
                    fontSize: 18,
                    letterSpacing: 0.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                _ForecastStrip(days: days),
                const SizedBox(height: 18),
                const _AirQualityCard(
                  aqiText: '3-Low Health Risk',
                  subtitle: 'AIR QUALITY',
                ),
                const SizedBox(height: 18),
                const _BottomTwoCards(),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ---------- Pieces ---------- */

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _GlassIconButton(
          icon: CupertinoIcons.line_horizontal_3_decrease,
          onPressed: () {},
        ),
        const Spacer(),
        const Text(
          '1:41',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const Spacer(),
        _GlassIconButton(
          icon: CupertinoIcons.location_solid,
          onPressed: () {},
        ),
      ],
    );
  }
}

class _LocationHeader extends StatelessWidget {
  final String location;
  final int max;
  final int min;

  const _LocationHeader({
    required this.location,
    required this.max,
    required this.min,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          location,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Max: $max°   Min:$min°',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(.85),
          ),
        ),
      ],
    );
  }
}

class _ForecastStrip extends StatelessWidget {
  final List<DayForecast> days;

  const _ForecastStrip({required this.days});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Stack(
        children: [
          ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 36),
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final d = days[i];
              final isToday = i == 0;
              return _PillForecast(day: d, highlighted: isToday);
            },
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: _CircleArrowButton(
              icon: CupertinoIcons.chevron_left,
              onTap: () {},
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: _CircleArrowButton(
              icon: CupertinoIcons.chevron_right,
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _PillForecast extends StatelessWidget {
  final DayForecast day;
  final bool highlighted;

  const _PillForecast({required this.day, this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    final bg = highlighted
        ? const [Color(0xFF5B59FF), Color(0xFF8A64F8)]
        : const [Color(0xFF4A4E9C), Color(0xFF7A5FB6)];

    return Container(
      width: 80,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: bg, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.35),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('${day.temp}°C', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          Icon(day.icon, size: 26),
          Text(day.label, style: TextStyle(color: Colors.white.withOpacity(.9))),
        ],
      ),
    );
  }
}

class _AirQualityCard extends StatelessWidget {
  final String subtitle;
  final String aqiText;

  const _AirQualityCard({required this.subtitle, required this.aqiText});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF5B2FB5), Color(0xFF7B49C7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.35),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          const _GlassIcon(
            icon: CupertinoIcons.wind,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(.9), fontSize: 12)),
                const SizedBox(height: 8),
                Text(
                  aqiText,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Row(
                  children: [
                    Text('See more', style: TextStyle(color: Colors.white.withOpacity(.92))),
                    const Spacer(),
                    const Icon(CupertinoIcons.chevron_right, size: 18),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomTwoCards extends StatelessWidget {
  const _BottomTwoCards();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _StatCard(
            title: 'SUNRISE',
            value: '5:11 AM',
            icon: CupertinoIcons.sunrise,
          ),
        ),
        SizedBox(width: 14),
        Expanded(
          child: _StatCard(
            title: 'UV INDEX',
            value: '4',
            icon: CupertinoIcons.sun_max,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFF3B2C65), Color(0xFF50327F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.3),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24),
          const Spacer(),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(.9)),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/* ---------- Small reusable bits ---------- */

class _CircleArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleArrowButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(.08),
          border: Border.all(color: Colors.white.withOpacity(.18)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _GlassIconButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onPressed,
      radius: 24,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(.15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.25),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}

class _GlassIcon extends StatelessWidget {
  final IconData icon;

  const _GlassIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(.15)),
      ),
      child: Icon(icon, size: 22),
    );
  }
}

/* ---------- Models ---------- */

class DayForecast {
  final String label;
  final int temp;
  final IconData icon;

  const DayForecast(this.label, this.temp, this.icon);
}
