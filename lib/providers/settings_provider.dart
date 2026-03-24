import 'package:flutter/material.dart';
import '../models/settings_model.dart';

class SettingsProvider with ChangeNotifier {
  final List<SettingsItem> _settingsItems = [
    const SettingsItem(
      title: 'Help & Support',
      routeName: '/help-support',
      contactInfo: ContactInfo(
        email: 'hello@devsrank.com',
        website: 'https://www.devsrank.com',
        websiteDisplay: 'www.devsrank.com',
        phone1: '+92 300 1234968',
        phone2: '+92 300 1234968',
      ),
    ),
    const SettingsItem(
      title: 'About Developer',
      routeName: '/about-developer',
      contactInfo: ContactInfo(
        email: 'info@devartist.com',
        website: 'https://www.thedevartist.com',
        websiteDisplay: 'thedevartist.com',
        phone1: '+92 320 3000555',
        location: 'Adam Plaza second floor Samanabad Faisalabad',
        company: 'DEV ARTIST | Tech Academy & Software Agency',
        social: 'Dev Artist Tech',
        description: 'Your trusted partner for tech education and software development',
        facebook: 'https://facebook.com/devartist',
        instagram: 'https://instagram.com/devartist',
        linkedin: 'https://linkedin.com/company/devartist',
        twitter: 'https://twitter.com/devartist',
      ),
    ),
    const SettingsItem(
      title: 'Rate Us',
      routeName: '/rate-us',
    ),
    const SettingsItem(
      title: 'Privacy Policy',
      routeName: '/privacy-policy',
    ),
    const SettingsItem(
      title: 'Terms & Condition',
      routeName: '/terms',
    ),
    const SettingsItem(
      title: 'Share App',
      routeName: '/share',
    ),
  ];

  List<SettingsItem> get settingsItems => _settingsItems;

  SettingsItem? getItemByTitle(String title) {
    try {
      return _settingsItems.firstWhere((item) => item.title == title);
    } catch (e) {
      return null;
    }
  }
}