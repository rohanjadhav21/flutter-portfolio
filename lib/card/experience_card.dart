import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/utils/color.dart';

class ExperienceCard extends StatelessWidget {
  final String title;
  final String company;
  final String period;
  final List<String> points;
  const ExperienceCard({super.key,
    required this.title,
    required this.company,
    required this.period,
    required this.points});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.borderColor,
          width: 1
        ),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.darkText,
          ),
          ),
          const SizedBox(height: 8),
          Text("$company • $period",
          style: TextStyle(
            fontSize: 13,
            color: AppColors.secondaryText,
            fontWeight: FontWeight.w500
          ),
          ),
          const SizedBox(
            height: 16,
          ),...points.map((point) => Padding(padding: EdgeInsets.only(
            bottom: 12
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("•",style: TextStyle(
                fontSize: 14,
                color: AppColors.darkText,
                fontWeight: FontWeight.w600
              ),),
              const SizedBox(width: 12),
              Expanded(child: Text(point,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.secondaryText,
                height: 1.5
              ),
              ))

            ],
          ),
          )).toList(),
        ],
      ),
    );
  }
}
