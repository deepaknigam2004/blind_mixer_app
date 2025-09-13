import 'package:flutter/material.dart';
import '../styles.dart';

class BlindMixerAppliedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final horizontal = 18.0;
    return Scaffold(
      appBar: AppBar(
        title: Text('Blind Mixer'),
        backgroundColor: AppColors.headerPink,
        leading: BackButton(color: Colors.black87),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(horizontal, 18, horizontal, 18),
        child: Column(
          children: [
            SizedBox(
              // height: MediaQuery.of(context).size.width * 0.45,
              child: Image.asset('assets/images/blind_mixer_applied.png', fit: BoxFit.contain),
            ),
            SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Upcoming Blind Date', style: sectionHeadingStyle(16)),
                  SizedBox(height: 6),
                  Text('Let Mixer surprise you with a match.', style: mutedStyle(13)),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        Icon(Icons.calendar_today_outlined, size: 18, color: AppColors.mutedText),
                        SizedBox(width: 8),
                        Text('September 28 • 10 PM', style: labelStyle(13)),
                      ]),
                      Flexible( // Added Flexible here
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min, // Added to prevent Row from taking full Flexible width
                            children: [
                              Icon(Icons.check, color: AppColors.primary, size: 18),
                              SizedBox(width: 8),
                              Flexible( // Added Flexible around Text to allow wrapping
                                child: Text('Applied for Blind Mixer', style: TextStyle(color: AppColors.primary)),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Spacer(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Likes'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Events'),
          BottomNavigationBarItem(icon: Icon(Icons.remove_red_eye), label: 'Mixer'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
