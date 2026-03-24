import 'package:flutter/material.dart';
import '../models/favorite_model.dart';
import '../models/credit_card_model.dart';
import '../models/identity_model.dart';
import '../models/secure_note_model.dart';

class FavoriteProvider with ChangeNotifier {
  List<FavoriteItem> _favoriteItems = [];

  List<FavoriteItem> get favoriteItems => _favoriteItems;

  void loadFavorites({
    required List<CreditCard> creditCards,
    required List<Identity> identities,
    required List<SecureNoteModel> notes,
  }) {
    _favoriteItems.clear();

    // Add favorite credit cards
    for (int i = 0; i < creditCards.length; i++) {
      if (creditCards[i].isFavorite) {
        _favoriteItems.add(FavoriteItem.fromCreditCard(creditCards[i], i));
      }
    }

    // Add favorite identities
    for (int i = 0; i < identities.length; i++) {
      if (identities[i].isFavorite) {
        _favoriteItems.add(FavoriteItem.fromIdentity(identities[i], i));
      }
    }

    // Add favorite notes
    for (int i = 0; i < notes.length; i++) {
      if (notes[i].isFavorite) {
        _favoriteItems.add(FavoriteItem.fromSecureNote(notes[i], i));
      }
    }

    notifyListeners();
  }

  void removeFavorite(String id) {
    _favoriteItems.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}