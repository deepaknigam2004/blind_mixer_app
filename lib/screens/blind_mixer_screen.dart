import 'package:flutter/material.dart';
import '../styles.dart';
import 'edit_profile_screen.dart'; // Import EditProfileScreen

class BlindMixerScreen extends StatefulWidget {
  @override
  _BlindMixerScreenState createState() => _BlindMixerScreenState();
}

class _BlindMixerScreenState extends State<BlindMixerScreen> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final horizontal = 18.0;

    return Scaffold(
      appBar: AppBar(
        title: Text('Blind Mixer'),
        backgroundColor: AppColors.headerPink,
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none))],
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(horizontal, 18, horizontal, 18),
        child: Column(
          children: [
            SizedBox(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset('assets/images/blind_mixer.png', fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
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
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/applied'),
                        child: Text('Fill out the Form'),
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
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
        showUnselectedLabels: true,
        onTap: (index) { // Add onTap handler
          if (index == 4) { // Check if Profile item is tapped
            Navigator.pushNamed(context, '/edit'); // Navigate to EditProfileScreen
          }
        },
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
