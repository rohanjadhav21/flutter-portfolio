import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/utils/color.dart';

class Project{
  final String name;
  final String description;
  final List<String> tags;

  Project(this.name, this.description, this.tags);
}

class ProjectCard extends StatelessWidget {
  final Project? project;
  const ProjectCard({super.key, this.project});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.borderColor,
            width: 1
          ),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project?.name ?? "No title",
                style:  TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkText,
                  height: 1.3,
                ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Text(project?.description ?? "No Description",style: TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryText,
                  height: 1.6,
                  fontWeight: FontWeight.w400,
                ),
                ),
              ],
            ),
            Wrap(
              spacing: 10,
              children: (project?.tags?? []).map((tag)=> Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,vertical: 6
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(tag,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.darkText,
                  fontWeight: FontWeight.w500
                ),),
              )).toList(),
            )
          ],
        ),
      
      ),
    );
  }
}
