import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';

class HealthScreen extends StatelessWidget {
  static const String routeName = '/health';

  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final int vehicleId =
        ModalRoute.of(context)?.settings.arguments as int? ?? 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vehicle health'),
      ),
      body: Container(
        color: const Color(0xFFF5F5F5),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderSection(vehicleId: vehicleId),
              const SizedBox(height: 16),
              const _HealthScoreCard(),
              const SizedBox(height: 16),
              const _SystemsHealthChart(),
              const SizedBox(height: 16),
              const _StatusGrid(),
              const SizedBox(height: 16),
              const _UpcomingMaintenanceCard(),
              const SizedBox(height: 16),
              const _AlertsSection(),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: 'Book service from health report',
                  onPressed: () {
                    // TODO: navigate to BookingScreen with prefilled details
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  final int vehicleId;

  const _HeaderSection({required this.vehicleId});

  @override
  Widget build(BuildContext context) {
    const String vehicleName = 'My primary car';
    const String vehicleNumber = 'OD 02 AB 1234';

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.directions_car_filled,
            color: Color(0xFFFFC107),
            size: 36,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                vehicleName,
                style: AppTextStyles.heading2,
              ),
              const SizedBox(height: 4),
              Text(
                vehicleNumber,
                style: AppTextStyles.body.copyWith(color: Colors.grey[700]),
              ),
              const SizedBox(height: 4),
              Text(
                'Overall health status for this vehicle.',
                style: AppTextStyles.body.copyWith(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HealthScoreCard extends StatelessWidget {
  const _HealthScoreCard();

  @override
  Widget build(BuildContext context) {
    const int score = 82;

    Color ringColor;
    String statusText;
    if (score >= 80) {
      ringColor = Colors.green;
      statusText = 'Good';
    } else if (score >= 50) {
      ringColor = Colors.orange;
      statusText = 'Attention needed';
    } else {
      ringColor = Colors.red;
      statusText = 'Critical';
    }

    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            _HealthRing(score: score, color: ringColor),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Overall health',
                    style: AppTextStyles.heading2.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    statusText,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ringColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'We monitor key systems like engine, battery, tyres and fluids to keep you safe.',
                    style: AppTextStyles.body.copyWith(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthRing extends StatelessWidget {
  final int score;
  final Color color;

  const _HealthRing({required this.score, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: score / 100,
            strokeWidth: 8,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$score',
                style: AppTextStyles.heading1.copyWith(fontSize: 20),
              ),
              const Text(
                '/100',
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SystemHealth {
  final String name;
  final int value;
  final Color color;

  SystemHealth({
    required this.name,
    required this.value,
    required this.color,
  });
}

class _SystemsHealthChart extends StatelessWidget {
  const _SystemsHealthChart();

  @override
  Widget build(BuildContext context) {
    final systems = [
      SystemHealth(name: 'Engine', value: 90, color: Colors.green),
      SystemHealth(name: 'Battery', value: 55, color: Colors.orange),
      SystemHealth(name: 'Tyres', value: 75, color: Colors.green),
      SystemHealth(name: 'Fluids', value: 40, color: Colors.red),
    ];

    const double maxHeight = 140;

    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bar_chart, color: AppColors.primaryDark, size: 20),
                const SizedBox(width: 6),
                Text(
                  'Systems health',
                  style: AppTextStyles.heading2.copyWith(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: maxHeight + 32,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: systems.map((s) {
                  final double barHeight =
                      (s.value.clamp(0, 100) / 100.0) * maxHeight;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${s.value}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 32,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: s.color,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: 48,
                        child: Text(
                          s.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 11,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusGrid extends StatelessWidget {
  const _StatusGrid();

  @override
  Widget build(BuildContext context) {
    final items = [
      _StatusItem(
        icon: Icons.engineering,
        title: 'Engine',
        value: 'Normal',
        color: Colors.green,
        detail: 'No active engine fault codes.',
      ),
      _StatusItem(
        icon: Icons.battery_charging_full,
        title: 'Battery',
        value: 'Low',
        color: Colors.orange,
        detail: 'Cranking power slightly weak, check soon.',
      ),
      _StatusItem(
        icon: Icons.tire_repair,
        title: 'Tyres',
        value: 'OK',
        color: Colors.green,
        detail: 'Rotation due in ~1500 km.',
      ),
      _StatusItem(
        icon: Icons.oil_barrel_outlined,
        title: 'Oil & fluids',
        value: 'Due soon',
        color: Colors.orange,
        detail: 'Service due in ~500 km or 10 days.',
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 120,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) => _StatusCard(item: items[index]),
    );
  }
}

class _StatusItem {
  final IconData icon;
  final String title;
  final String value;
  final Color color;
  final String detail;

  _StatusItem({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
    required this.detail,
  });
}

class _StatusCard extends StatelessWidget {
  final _StatusItem item;

  const _StatusCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(item.icon, color: item.color),
            const SizedBox(height: 6),
            Text(
              item.title,
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 2),
            Text(
              item.value,
              style: AppTextStyles.body.copyWith(
                fontSize: 11,
                color: item.color,
              ),
            ),
            const SizedBox(height: 4),
            // use a fixed spacer instead of full Spacer to avoid tight overflows
            SizedBox(height: 4),
            Expanded(
              child: Text(
                item.detail,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body.copyWith(
                  fontSize: 11,
                  height: 1.1,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UpcomingMaintenanceCard extends StatelessWidget {
  const _UpcomingMaintenanceCard();

  @override
  Widget build(BuildContext context) {
    const String nextService = 'General service';
    const String dueWhen = 'Due in 12 days or 500 km';

    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(
              Icons.event_available,
              color: Color(0xFFFFA000),
              size: 32,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upcoming maintenance',
                    style: AppTextStyles.heading2.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    nextService,
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dueWhen,
                    style: AppTextStyles.body.copyWith(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AlertsSection extends StatelessWidget {
  const _AlertsSection();

  @override
  Widget build(BuildContext context) {
    final alerts = [
      {
        'title': 'Battery health warning',
        'time': '2 hours ago',
        'severity': 'Medium',
      },
      {
        'title': 'Tyre rotation due soon',
        'time': 'Yesterday',
        'severity': 'Low',
      },
    ];

    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber_rounded,
                    color: Colors.orange.shade700),
                const SizedBox(width: 6),
                Text(
                  'Recent alerts',
                  style: AppTextStyles.heading2.copyWith(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (alerts.isEmpty)
              Text(
                'No active alerts. You are good to go!',
                style: AppTextStyles.body.copyWith(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              )
            else
              ...alerts.map(
                (a) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  leading: const Icon(
                    Icons.circle,
                    size: 10,
                    color: Colors.orange,
                  ),
                  title: Text(
                    a['title'] as String,
                    style: AppTextStyles.body.copyWith(fontSize: 13),
                  ),
                  subtitle: Text(
                    '${a['time']} • ${a['severity']}',
                    style: AppTextStyles.body.copyWith(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
