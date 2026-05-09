import 'package:flutter/material.dart';
import 'package:profile/card/footer_column.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 60,horizontal: 40
      ),
      color: Color(0xFF0f0f0f),
      child: Center(
        child: SizedBox(
          width: 1300,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FooterColumn(title: "Quick Links",
                      items: ["Homes","About","Projects","Contact"]),
                  FooterColumn(title: "Connect", 
                      items: [
                        "LinkedIn","GitHub","Twitter","Email"
                      ]),
                  FooterColumn(title: "Services", 
                      items:[
                        "App DEvelopment" ,"UI/UX Design", "Consulting","Training"
                      ]),
                ],
              ),
              SizedBox(
                height: 40,
              ),
              Container(height: 1,color: Colors.grey[800],),
              SizedBox(height: 28),
              Text('©  2026 Rohan Jadhav. All rights reserved. | Built with Flutter & Firebase',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
                fontWeight: FontWeight.w500,
              ),
              )
            ],
            
          ),
        ),
      ),
    );
  }
}
