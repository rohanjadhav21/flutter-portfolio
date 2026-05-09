import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/utils/color.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80,horizontal: 40), 
        color: Colors.white,
      child: Center(
        child: SizedBox(
          width: 900,
          child: Column(
            children: [
              Text("Building Scalable Mobile Solutions",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.darkText,
                height: 1.3
              ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Text("Specializing in developing high-performance , scalable mobile applications with a focus on user experience and clean architecture. Experienced in building production-ready apps using modern technologies and best practices.",
              style: TextStyle(
                fontSize: 15,
                color: AppColors.secondaryText,
                height: 1.8,
                fontWeight: FontWeight.w400,
              ),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
    );
  }
}
