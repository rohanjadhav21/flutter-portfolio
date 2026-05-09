import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/Sections/skill_bar.dart';
import 'package:profile/utils/color.dart';

class  TechSkillsSection extends StatelessWidget {
  const  TechSkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80,horizontal: 40),
      color: AppColors.lightGray,
      child: Center(
        child: SizedBox(
          width: 1100,
          child: Column(
            children: [
              Text("Technical Expertise",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.darkText,
              ),
              ),
              const SizedBox(height: 60),
              Wrap(
                spacing: 60,
                runSpacing: 50,
                children: [
                  SkillBar(skill: "UI/UX Design", percentage: 95),
                  SkillBar(skill: "Flutter", percentage: 90),
                  SkillBar(skill: "Firebase", percentage: 88),
                  SkillBar(skill: "Dart", percentage: 90),
                  SkillBar(skill: "REST APIs", percentage: 85),
                  SkillBar(skill: "State Management", percentage: 92),
                  SkillBar(skill: "Git Hub", percentage: 80),
                  SkillBar(skill: "Power Bi", percentage: 79),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
