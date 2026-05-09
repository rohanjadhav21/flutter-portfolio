import 'package:flutter/cupertino.dart';
import 'package:profile/utils/color.dart';

class StatsCard extends StatelessWidget {
  final String number;
  final String label;

  const StatsCard({super.key,
    required this.number,
    required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(number,
        style: const TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: AppColors.darkText
        ),
        ),
        const SizedBox(height: 12),
        Text(label,
        style: const TextStyle(
          fontSize: 13,
          color: AppColors.secondaryText,
          fontWeight: FontWeight.w500,
        ),
        )
      ],
    );
  }
}
