import 'package:flutter/material.dart';
import 'package:profile/utils/color.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final bool isDark;
  final VoidCallback onPressed;

  const ActionButton({super.key,
    required this.label,
    required this.isDark,
    required this.onPressed});

  @override
  Widget build(BuildContext context) {
    if (isDark) {
      return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkText,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32,
            vertical: 16),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8)
            ),
          ),
          child: Text(label,style: const TextStyle(fontSize: 14,fontWeight: FontWeight.w600),));
    }else{
      return OutlinedButton(onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.darkText,width: 1.5),
            foregroundColor: AppColors.darkText,
            padding: const EdgeInsets.symmetric(horizontal: 32,vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Text(label,style: const TextStyle(fontSize: 14,fontWeight: FontWeight.w600))
      );
    }
  }
}


