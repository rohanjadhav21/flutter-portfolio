import 'package:flutter/cupertino.dart';
import 'package:profile/utils/color.dart';

class EducationColumn extends StatelessWidget {
  final IconData icon;
  final String category;
  final String title;
  final List<String> items;
  const EducationColumn({super.key,
    required this.icon,
    required this.category,
    required this.title,
    required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
width: 380,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon,size: 28,color: AppColors.darkText),
          const SizedBox(height: 16),
          Text(category,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.darkText
          ),),
          SizedBox(height: 4),
          Text(title,
          style: TextStyle(
            fontSize: 13,
            color: AppColors.secondaryText,
            fontWeight: FontWeight.w500,
          ),), SizedBox(height: 4),
          ...items.map((item) => Padding(
              padding: EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 6,
                height: 6,
                margin: EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  color: AppColors.darkText,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              SizedBox(width: 12),
              Expanded(child: Text(
                item,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryText,
                ),
              ))
            ],
          ),
          )).toList(),
        ],
      ),
    );
  }
}
