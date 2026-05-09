import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/stats_card.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 80,horizontal: 40
      ),
      color: Colors.white,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StatsCard(number: '4.3', label: 'Average Rating'),
            const SizedBox( width: 60),
            StatsCard(number: '2', label: 'Projects'),
            const SizedBox( width: 60),
            StatsCard(number: "4", label: "Technologies"),
            SizedBox(width: 60),
            ],
        ),
      )
    );
  }
}
