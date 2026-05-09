import 'package:flutter/cupertino.dart';
import 'package:profile/utils/color.dart';

class BadgeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const BadgeButton({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.darkText,width: 1.5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,size: 18,color: AppColors.darkText),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.darkText
            ),
          )
        ],
      ),
    );
  }
}
