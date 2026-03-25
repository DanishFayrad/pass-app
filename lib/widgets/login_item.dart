class LoginItem {
  final String id;
  final String appName;
  final String appIconPath;
  final String username;
  final String password;
  final String url;
  final bool isFavourite;

  LoginItem({
    required this.id,
    required this.appName,
    required this.appIconPath,
    required this.username,
    required this.password,
    required this.url,
    this.isFavourite = false,
  });

  LoginItem copyWith({
    String? id,
    String? appName,
    String? appIconPath,
    String? username,
    String? password,
    String? url,
    bool? isFavourite,
  }) {
    return LoginItem(
      id: id ?? this.id,
      appName: appName ?? this.appName,
      appIconPath: appIconPath ?? this.appIconPath,
      username: username ?? this.username,
      password: password ?? this.password,
      url: url ?? this.url,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'appName': appName,
        'appIconPath': appIconPath,
        'username': username,
        'password': password,
        'url': url,
        'isFavourite': isFavourite,
      };

  factory LoginItem.fromJson(Map<String, dynamic> json) => LoginItem(
        id: json['id'],
        appName: json['appName'],
        appIconPath: json['appIconPath'],
        username: json['username'],
        password: json['password'],
        url: json['url'],
        isFavourite: json['isFavourite'] ?? false,
      );
}
