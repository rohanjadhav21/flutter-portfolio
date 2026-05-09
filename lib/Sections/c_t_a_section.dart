import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/utils/color.dart';

class CTASection extends StatelessWidget {
  const CTASection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: AppColors.darkBg,
      child: Center(
        child: Column(
          children: [
            Text("Let\'s Build Something Great",
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.2
            ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 600,
              child: Text("Ready to discuss your next project? I\m always open to exploring innovative ideas and creating exceptional digital experiences.",
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[400],
                height: 1.6
              ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.darkBg,
                      padding: EdgeInsets.symmetric(horizontal: 40,
                      vertical: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                    child: Text("Get In Touch",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700
                    ),
                    )),
                SizedBox(width: 16),
                OutlinedButton(onPressed: (){},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: Colors.white,width: 1.5
                      ),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,vertical: 16
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                    child: Text(
                      "View My Work",
                      style: TextStyle(
                        fontSize: 14,fontWeight: FontWeight.w700
                      ),
                    ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
