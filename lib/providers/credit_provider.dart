  import 'package:flutter/material.dart';
  import 'package:shared_preferences/shared_preferences.dart';
  import 'dart:convert';
  import '../models/credit_card_model.dart';
  import '../utils/constants.dart';

  class CreditProvider with ChangeNotifier {
    List<CreditCard> _cards = [];

    List<CreditCard> get cards => _cards;

    Future<void> loadCards() async {
      final prefs = await SharedPreferences.getInstance();
      String? cardsString = prefs.getString(AppConstants.prefCreditCards);

      if (cardsString != null) {
        List<dynamic> cardsJson = json.decode(cardsString);
        _cards = cardsJson.map((json) => CreditCard.fromJson(json)).toList();
      }
      notifyListeners();
    }

    Future<void> addCard(CreditCard card) async {
      _cards.add(card);
      await _saveToPrefs();
      notifyListeners();
    }

    Future<void> updateCard(int index, CreditCard card) async {
      if (index >= 0 && index < _cards.length) {
        _cards[index] = card;
        await _saveToPrefs();
        notifyListeners();
      }
    }

    Future<void> deleteCard(int index) async {
      if (index >= 0 && index < _cards.length) {
        _cards.removeAt(index);
        await _saveToPrefs();
        notifyListeners();
      }
    }

    Future<void> toggleFavorite(int index, bool isFavorite) async {
      if (index >= 0 && index < _cards.length) {
        _cards[index].isFavorite = isFavorite;
        await _saveToPrefs();
        notifyListeners();
      }
    }

    Future<void> _saveToPrefs() async {
      final prefs = await SharedPreferences.getInstance();
      List<Map<String, dynamic>> cardsJson =
      _cards.map((card) => card.toJson()).toList();
      await prefs.setString(AppConstants.prefCreditCards, json.encode(cardsJson));
    }
  }