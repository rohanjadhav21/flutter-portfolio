import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/card/project_card.dart';
import 'package:profile/utils/color.dart';

class FeaturedProjectSection extends StatelessWidget {
  const FeaturedProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects =[
      Project("Flutter & Dart Learning Notes App",
          "This app serves as a personal learning companion for beginners and intermediate developers who want to master Flutter and Dart ",
          ["Flutter","Firebase","Backend","Database"]),
      Project("Flutter Portfolio Website",
          "A responsive personal portfolio website built using Flutter Web to showcase my projects, skills, experience, and contact information with a modern and clean user interface.",
          ["Flutter", "Dart", "Responsive UI", "Web"])
    ];
    return SingleChildScrollView(
      child: Container(
      width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 80,horizontal: 40),
        color: Colors.white,
        child: Center(
          child: SizedBox(
            width: 1300,
            child: Column(
              children: [
                Text("Featured Projects",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkText,
                ),),
                SizedBox(height: 60),
                GridView.count(crossAxisCount: 2,
                shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 32,
                  mainAxisSpacing: 32,
                  childAspectRatio: 1.1,
                  children: projects.map((p) => ProjectCard(project: p)).toList(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

}
