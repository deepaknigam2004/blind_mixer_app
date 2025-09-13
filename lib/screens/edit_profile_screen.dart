import 'package:flutter/material.dart';
import '../styles.dart';
import '../widgets/photo_tile.dart';
import '../widgets/settings_item.dart';

class EditProfileScreen extends StatelessWidget {
  final List<String> photos = [
    'assets/images/profile1.png',
    'assets/images/profile2.png',
    'assets/images/profile3.png',
    'assets/images/profile4.png',
    'assets/images/profile5.png',
    'assets/images/profile6.png',
  ];

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = 16.0;
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile'),
        backgroundColor: AppColors.headerPink,
        leading: BackButton(color: Colors.black87),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: AppColors.headerPink,
              padding: EdgeInsets.fromLTRB(horizontalPadding, 12, horizontalPadding, 18),
              child: Column(
                children: [
                  SizedBox(
                    height: 300,
                    child: GridView.count(
                      crossAxisCount: 3,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.85,
                      physics: NeverScrollableScrollPhysics(),
                      children: List.generate(photos.length, (i) {
                        return PhotoTile(
                          assetPath: photos[i],
                          isPrimary: i == 1,
                          onTap: () {},
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              color: AppColors.background,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your details', style: sectionHeadingStyle(16)),
                  SizedBox(height: 10),
                  Card(
                    elevation: 0,
                    color: AppColors.cardBg,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      children: [
                        SettingsItem(icon: Icons.person, title: 'About me (Bio)', subtitle: 'Tap to edit'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.search, title: 'What are you looking for?'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.transgender, title: 'Gender'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.cake, title: 'Birthday (Age)'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.height, title: 'Height'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.favorite_outline, title: 'Interested in?'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.flag, title: 'Sexuality'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.groups, title: 'Relationship'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.public, title: 'Ethnicity'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.child_care, title: 'Kids'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.local_drink, title: 'Drinking'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.smoke_free, title: 'Smoking'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.spa, title: 'Marijuana'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.self_improvement, title: 'Religious Beliefs'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.how_to_vote, title: 'Political Views'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.interests, title: 'Interest and Hobbies'),
                        Divider(height: 0, color: AppColors.divider),
                        SettingsItem(icon: Icons.style, title: 'Values & Lifestyle'),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Take the quiz again'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 52),
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
