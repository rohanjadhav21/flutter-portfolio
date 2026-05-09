import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/card/experience_card.dart';
import 'package:profile/utils/color.dart';

class WorkExperienceSection extends StatelessWidget {
  const WorkExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
         width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 80,horizontal: 40),
      color: AppColors.lightGray,
      child: Center(
        child: SizedBox(
          width: 1000,
          child: Column(
            children: [
              Text("Work Experience",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.darkText
              ),
              ),
              const SizedBox(height: 60),
              ExperienceCard(
                  title: "Junior Flutter Developer",
                  company: "just Acadmy",
                  period: "",
                  points: [

                  ]),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.borderColor,width: 1
                  ),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Professional Development",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkText
                    ),
                    ),
                    const SizedBox(height: 12),
                    Text('Continuous learner focused on staying updated with latest technologies, attending conferences, and contributing to open-source projects',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.secondaryText,
                      height: 1.6
                    ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
