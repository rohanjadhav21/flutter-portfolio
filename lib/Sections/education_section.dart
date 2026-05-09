import 'package:flutter/material.dart';
import 'package:profile/card/education_column.dart';
import 'package:profile/utils/color.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child:Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: 80,
          horizontal: 40,
        ),
        color: AppColors.lightGray,
        child: Center(
          child: SizedBox(
            width: 1000,
            child: Column(
              children: [
                Text(
                  "Education & Certifications",
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 60),
                Wrap(
                  spacing: 30,
                  runSpacing: 30,
                  alignment: WrapAlignment.center,
                  children: [
                    EducationColumn(
                      icon: Icons.school,
                      category: 'Bachelor\'s Degree',

                      title: 'Information Technology',
                      items: [
                        "Mobile App Development",
                        "Data Analyst",
                      ],
                    ),
                    EducationColumn(
                      icon: Icons.verified,
                      category: "Certification",
                      title: "Professional Development",
                      items: [
                        "Flutter Certification",
                        "Power BI Training Certification",
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}