import 'package:flutter/material.dart';
import 'package:profile/Sections/about_section.dart';
import 'package:profile/Sections/c_t_a_section.dart';
import 'package:profile/Sections/education_section.dart';
import 'package:profile/Sections/featured_project_section.dart';
import 'package:profile/Sections/footer_section.dart';
import 'package:profile/Sections/key_achievements_section.dart';
import 'package:profile/Sections/tech_skills_section.dart';
import 'package:profile/Sections/work_experience_section.dart';
import 'package:profile/stats_section.dart';

import 'header_section.dart';

class PortfolioHome extends StatelessWidget {
  const PortfolioHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Colors.white,
    body: SingleChildScrollView(
      child: Column(
        children: [
        HeaderSection(),
        StatsSection(),
        AboutSection(),
        TechSkillsSection(),
        FeaturedProjectSection(),
          EducationSection(),
          CTASection(),
          FooterSection(),
]
      ),
    ),
    );
  }
}
