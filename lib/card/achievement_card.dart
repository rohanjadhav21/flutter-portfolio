import 'package:flutter/material.dart';
import 'package:profile/utils/color.dart';

class AchievementCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const AchievementCard({super.key,
    required this.icon,
    required this.title,
    required this.description
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.lightGray,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.darkText,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon,color: Colors.white,size: 28),
            ),
            SizedBox(height: 20),
            Text(title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.darkText
            ),
            textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(description,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.secondaryText,
              height: 1.6,
            ),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
