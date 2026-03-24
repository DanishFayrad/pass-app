enum FavoriteItemType {
  credit,
  identity,
  note,
}

class FavoriteItem {
  final String id;
  final String title;
  final String? subtitle;
  final String? websiteLink;
  final String imagePath;
  final FavoriteItemType type;
  final dynamic originalItem;
  final int? originalIndex;

  FavoriteItem({
    required this.id,
    required this.title,
    this.subtitle,
    this.websiteLink,
    required this.imagePath,
    required this.type,
    required this.originalItem,
    this.originalIndex,
  });

  factory FavoriteItem.fromCreditCard(dynamic card, int index) {
    return FavoriteItem(
      id: 'credit_$index',
      title: card.holderName,
      subtitle: '**** ${card.cardNumber.substring(card.cardNumber.length - 4)}',
      websiteLink: null,
      imagePath: 'assets/images/card.png',
      type: FavoriteItemType.credit,
      originalItem: card,
      originalIndex: index,
    );
  }

  factory FavoriteItem.fromIdentity(dynamic identity, int index) {
    return FavoriteItem(
      id: 'identity_$index',
      title: identity.fullName,
      subtitle: identity.company,
      websiteLink: null,
      imagePath: 'assets/images/profile.png',
      type: FavoriteItemType.identity,
      originalItem: identity,
      originalIndex: index,
    );
  }

  factory FavoriteItem.fromSecureNote(dynamic note, int index) {
    String? websiteLink;
    String? subtitle;

    if (note.content.startsWith('https://')) {
      websiteLink = note.content;
    }
    else if (note.content.startsWith('www.')) {
      websiteLink = 'https://${note.content}';
    }
    else if (note.content.endsWith('.com') ||
        note.content.endsWith('.net') ||
        note.content.endsWith('.org') ||
        note.content.contains('.com/') ||
        note.content.contains('.net/') ||
        note.content.contains('.org/')) {
      if (!note.content.startsWith('http')) {
        websiteLink = 'https://${note.content}';
      } else {
        websiteLink = note.content;
      }
    }
    else {
      subtitle = note.content.length > 30
          ? '${note.content.substring(0, 30)}...'
          : note.content;
    }

    return FavoriteItem(
      id: 'note_${note.id}',
      title: note.title,
      subtitle: subtitle,
      websiteLink: websiteLink,
      imagePath: 'assets/images/note.png',
      type: FavoriteItemType.note,
      originalItem: note,
      originalIndex: index,
    );
  }
}