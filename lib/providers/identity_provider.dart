import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/identity_model.dart';

class IdentityProvider with ChangeNotifier {
  List<Identity> _identities = [];

  List<Identity> get identities => _identities;

  IdentityProvider() {
    loadIdentities();
  }

  Future<void> loadIdentities() async {
    final prefs = await SharedPreferences.getInstance();
    final String? identitiesJson = prefs.getString('identities');

    if (identitiesJson != null) {
      final List<dynamic> decoded = json.decode(identitiesJson);
      _identities = decoded.map((item) => Identity(
        firstName: item['firstName'],
        lastName: item['lastName'],
        gender: item['gender'],
        birthDate: item['birthDate'],
        occupation: item['occupation'],
        company: item['company'],
        department: item['department'],
        jobTitle: item['jobTitle'],
        address: item['address'],
        email: item['email'],
        cellPhone: item['cellPhone'],
        isFavorite: item['isFavorite'] ?? false,
      )).toList();
    }
    notifyListeners();
  }

  Future<void> _saveIdentities() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encoded = _identities.map((identity) => {
      'firstName': identity.firstName,
      'lastName': identity.lastName,
      'gender': identity.gender,
      'birthDate': identity.birthDate,
      'occupation': identity.occupation,
      'company': identity.company,
      'department': identity.department,
      'jobTitle': identity.jobTitle,
      'address': identity.address,
      'email': identity.email,
      'cellPhone': identity.cellPhone,
      'isFavorite': identity.isFavorite,
    }).toList();

    await prefs.setString('identities', json.encode(encoded));
  }

  void addIdentity(Identity identity) {
    _identities.add(identity);
    _saveIdentities();
    notifyListeners();
  }

  void updateIdentity(int index, Identity updatedIdentity) {
    if (index >= 0 && index < _identities.length) {
      _identities[index] = updatedIdentity;
      _saveIdentities();
      notifyListeners();
    }
  }

  void deleteIdentity(int index) {
    if (index >= 0 && index < _identities.length) {
      _identities.removeAt(index);
      _saveIdentities();
      notifyListeners();
    }
  }

  void toggleFavorite(int index, bool isFavorite) {
    if (index >= 0 && index < _identities.length) {
      _identities[index] = _identities[index].copyWith(isFavorite: isFavorite);
      _saveIdentities();
      notifyListeners();
    }
  }
}