import 'dart:async';
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import '../data/sample_data.dart';
import '../models/world_city.dart';
import '../theme/breezy_colors.dart';
import '../widgets/glass_panel.dart';

class ClockScreen extends StatefulWidget {
  const ClockScreen({super.key});

  @override
  State<ClockScreen> createState() => _ClockScreenState();
}

class _ClockScreenState extends State<ClockScreen> {
  Timer? _ticker;
  DateTime _now = DateTime.now().toUtc();

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() => _now = DateTime.now().toUtc());
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  _FormattedZone _format(WorldCity city) {
    final location = tz.getLocation(city.timeZone);
    final dt = tz.TZDateTime.from(_now, location);
    final rawHour = dt.hour;
    final period = rawHour >= 12 ? 'PM' : 'AM';
    final hour12 = (rawHour % 12 == 0 ? 12 : rawHour % 12).toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    final second = dt.second.toString().padLeft(2, '0');

    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final date = '${weekdays[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}';

    final offsetHours = dt.timeZoneOffset.inMinutes / 60.0;
    final sign = offsetHours >= 0 ? '+' : '';
    final offsetLabel = offsetHours % 1 == 0
        ? 'UTC$sign${offsetHours.toInt()}'
        : 'UTC$sign${offsetHours.toStringAsFixed(1)}';

    return _FormattedZone(
      time: '$hour12:$minute',
      second: second,
      period: period,
      date: date,
      offset: offsetLabel,
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = worldCities.firstWhere((c) => c.isPrimary);
    final secondary = worldCities.where((c) => !c.isPrimary).toList();
    final p = _format(primary);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'World Clock',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 6),
        const Text(
          'Live 12-hour AM/PM clocks anchored to Algeria with IANA timezone and automatic DST updates.',
          style: TextStyle(color: BreezyColors.muted, fontSize: 13, height: 1.45),
        ),
        const SizedBox(height: 20),
        GlassPanel(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Primary Timezone · ${primary.timeZone}',
                style: const TextStyle(color: BreezyColors.cyan, fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              Text(
                '${primary.city}, ${primary.country}',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 4),
              Text(
                '${p.date} · ${p.offset}',
                style: const TextStyle(color: BreezyColors.muted, fontSize: 13),
              ),
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    p.time,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                      color: BreezyColors.ink,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    p.second,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: BreezyColors.cyan,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    p.period,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: BreezyColors.muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final city in secondary) ...[
          () {
            final t = _format(city);
            return GlassPanel(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${city.country} · ${t.offset}',
                        style: const TextStyle(color: BreezyColors.muted, fontSize: 11),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        city.city,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        t.date,
                        style: const TextStyle(color: BreezyColors.muted, fontSize: 12),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        t.time,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: BreezyColors.ink,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        t.second,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: city.accent,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        t.period,
                        style: const TextStyle(color: BreezyColors.muted, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }(),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _FormattedZone {
  final String time;
  final String second;
  final String period;
  final String date;
  final String offset;

  const _FormattedZone({
    required this.time,
    required this.second,
    required this.period,
    required this.date,
    required this.offset,
  });
}
