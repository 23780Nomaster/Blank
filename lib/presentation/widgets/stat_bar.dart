import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class StatBar extends StatelessWidget {
  final String label;
  final double current;
  final double max;
  final Color color;
  final IconData icon;

  const StatBar({
    super.key,
    required this.label,
    required this.current,
    required this.max,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    double percent = (current / max).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 20),
                  const SizedBox(width: 8),
                  Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              Text('${current.toInt()} / ${max.toInt()}'),
            ],
          ),
          const SizedBox(height: 4),
          LinearPercentIndicator(
            lineHeight: 14.0,
            percent: percent,
            backgroundColor: Colors.grey[800],
            progressColor: color,
            barRadius: const Radius.circular(7),
            animation: true,
            animationDuration: 500,
          ),
        ],
      ),
    );
  }
}
