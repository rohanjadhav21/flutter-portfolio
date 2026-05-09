import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/card/achievement_card.dart';
import 'package:profile/utils/color.dart';

class KeyAchievementsSection extends StatelessWidget {
  const KeyAchievementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 80,horizontal: 40),
      color: Colors.white,
      child: Center(
        child: SizedBox(
          width: 1300,
          child: Column(
            children: [
              Text("Key Achievements",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.darkText
              ),
              ),
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AchievementCard(icon: Icons.emoji_events,
                      title: "Award",
                      description: "Award")
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
