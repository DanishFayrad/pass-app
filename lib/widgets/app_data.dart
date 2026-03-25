class AppData {
  final String name;
  final String iconPath;
  final String url;

  const AppData({
    required this.name,
    required this.iconPath,
    required this.url,
  });
}

const List<AppData> kAvailableApps = [
  //AppData(name: 'Netflix', iconPath: 'assets/app_icons/netflix.png', url: 'https://www.netflix.com'),
  AppData(name: 'Instagram', iconPath: 'assets/app_icons/instagram.png', url: 'https://www.instagram.com'),
 // AppData(name: 'Google', iconPath: 'assets/app_icons/google.png', url: 'https://www.google.com'),
  AppData(name: 'Facebook', iconPath: 'assets/app_icons/facebook.png', url: 'https://www.facebook.com/login'),
  AppData(name: 'LinkedIn', iconPath: 'assets/app_icons/linkedin.png', url: 'https://www.linkedin.com/login'),
  AppData(name: 'TikTok', iconPath: 'assets/app_icons/tiktok.png', url: 'https://www.tiktok.com'),
  AppData(name: 'WhatsApp', iconPath: 'assets/app_icons/whatsapp.png', url: 'https://web.whatsapp.com'),
  AppData(name: 'Twitter', iconPath: 'assets/app_icons/twitter.png', url: 'https://twitter.com/login'),
  AppData(name: 'YouTube', iconPath: 'assets/app_icons/youtube.png', url: 'https://www.youtube.com'),
  AppData(name: 'Pinterest', iconPath: 'assets/app_icons/pinterest.png', url: 'https://www.pinterest.com'),
  AppData(name: 'Snapchat', iconPath: 'assets/app_icons/snapchat.png', url: 'https://www.snapchat.com'),
  AppData(name: 'Spotify', iconPath: 'assets/app_icons/spotify.png', url: 'https://www.spotify.com'),
  AppData(name: 'Behance', iconPath: 'assets/app_icons/behance.png', url: 'https://www.behance.net'),
  AppData(name: 'Figma', iconPath: 'assets/app_icons/figma.png', url: 'https://www.figma.com'),
 // AppData(name: 'GitHub', iconPath: 'assets/app_icons/github.png', url: 'https://www.github.com'),
 // AppData(name: 'Discord', iconPath: 'assets/app_icons/discord.png', url: 'https://www.discord.com'),
 // AppData(name: 'Amazon', iconPath: 'assets/app_icons/amazon.png', url: 'https://www.amazon.com'),
 // AppData(name: 'Apple', iconPath: 'assets/app_icons/apple.png', url: 'https://appleid.apple.com'),
 // AppData(name: 'Microsoft', iconPath: 'assets/app_icons/microsoft.png', url: 'https://login.microsoftonline.com'),
 // AppData(name: 'Dropbox', iconPath: 'assets/app_icons/dropbox.png', url: 'https://www.dropbox.com/login'),
];
