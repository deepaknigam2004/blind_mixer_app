import 'package:flutter/material.dart';
import '../styles.dart';

class SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  const SettingsItem({
    Key? key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 0),
      leading: Icon(icon, color: AppColors.mutedText),
      title: Text(title, style: labelStyle()),
      subtitle: subtitle != null ? Text(subtitle!, style: mutedStyle(12)) : null,
      trailing: Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
