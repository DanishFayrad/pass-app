class ContactInfo {
  final String? email;
  final String? website;
  final String? websiteDisplay;
  final String? phone1;
  final String? phone2;
  final String? location;
  final String? company;
  final String? social;
  final String? description;
  final String? facebook;
  final String? instagram;
  final String? linkedin;
  final String? twitter;

  const ContactInfo({
    this.email,
    this.website,
    this.websiteDisplay,
    this.phone1,
    this.phone2,
    this.location,
    this.company,
    this.social,
    this.description,
    this.facebook,
    this.instagram,
    this.linkedin,
    this.twitter,
  });
}

class SettingsItem {
  final String title;
  final String routeName;
  final ContactInfo? contactInfo;

  const SettingsItem({
    required this.title,
    required this.routeName,
    this.contactInfo,
  });
}