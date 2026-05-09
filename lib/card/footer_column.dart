import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FooterColumn extends StatelessWidget {
  final String title;
  final List<String> items;
  const FooterColumn({super.key,
    required this.title,
    required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: Colors.white
        ),
        ),
        SizedBox(height: 16),
        ...items.map((item) => Padding(padding: EdgeInsets.only(
          bottom: 10
        ),
        child: Text(item,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[400],
          fontWeight: FontWeight.w400
        ),
        ),
        )).toList(),
      ],
    );
  }
}
