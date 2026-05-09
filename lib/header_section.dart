import 'package:flutter/material.dart';
import 'package:profile/Buttons/action_button.dart';
import 'package:profile/Buttons/badge_button.dart';
import 'package:profile/utils/color.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80,horizontal: 40),
      color: AppColors.lightGray,
      child: Center(
        child: Column(
          children: [
            Icon(Icons.phone_iphone,size: 48,color: AppColors.darkText),
            const SizedBox(height: 32),
            Text('Rohan Jadhav',style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontSize: 48,
              fontWeight: FontWeight.w700,
              color: AppColors.darkText,
              height: 1.2
            ),),
            const SizedBox(height: 24),

            Wrap(
              spacing: 16,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                  BadgeButton(icon: Icons.design_services, label: "UI/UX"),
                  BadgeButton(icon: Icons.code, label: "Development"),
                  BadgeButton(icon: Icons.smartphone, label: "Mobile Apps"),
              ],
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 600,
              child: Text(
                'Crafting beautiful, scalable mobile solutions',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.secondaryText,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ActionButton(label: "Download CV",
                    isDark: false,
                    onPressed: (){}
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
