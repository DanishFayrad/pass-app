import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/secure_note_model.dart';

class SecureNoteProvider with ChangeNotifier {
  List<SecureNoteModel> _notes = [];

  List<SecureNoteModel> get notes => _notes;

  SecureNoteProvider() {
    loadNotes();
  }

  Future<void> loadNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? notesString = prefs.getString('secure_notes');

      if (notesString != null) {
        List<dynamic> notesJson = json.decode(notesString);
        _notes = notesJson.map((json) => SecureNoteModel.fromMap(json)).toList();
      } else {
        _notes = [];
      }
      notifyListeners();
    } catch (e) {
      print('Error loading notes: $e');
      _notes = [];
    }
  }

  Future<void> _saveNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<Map<String, dynamic>> notesJson =
      _notes.map((note) => note.toMap()).toList();
      await prefs.setString('secure_notes', json.encode(notesJson));
    } catch (e) {
      print('Error saving notes: $e');
    }
  }

  SecureNoteModel? getNoteById(String id) {
    try {
      return _notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  SecureNoteModel? getNoteByIndex(int index) {
    if (index >= 0 && index < _notes.length) {
      return _notes[index];
    }
    return null;
  }

  Future<void> addNote({
    required String title,
    required String content,
    bool isFavorite = false,
    String? category,
  }) async {
    final newNote = SecureNoteModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      isFavorite: isFavorite,
    );

    _notes.add(newNote);
    await _saveNotes();
    notifyListeners();
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
    bool? isFavorite,
    String? category,
  }) async {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      _notes[index] = _notes[index].copyWith(
        title: title,
        content: content,
        isFavorite: isFavorite,
      );
      await _saveNotes();
      notifyListeners();
    }
  }

  Future<void> updateNoteByIndex({
    required int index,
    required String title,
    required String content,
    bool? isFavorite,
    String? category,
  }) async {
    if (index >= 0 && index < _notes.length) {
      _notes[index] = _notes[index].copyWith(
        title: title,
        content: content,
        isFavorite: isFavorite,
      );
      await _saveNotes();
      notifyListeners();
    }
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((note) => note.id == id);
    await _saveNotes();
    notifyListeners();
  }

  Future<void> deleteNoteByIndex(int index) async {
    if (index >= 0 && index < _notes.length) {
      _notes.removeAt(index);
      await _saveNotes();
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(String id) async {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      _notes[index] = _notes[index].copyWith(
        isFavorite: !_notes[index].isFavorite,
      );
      await _saveNotes();
      notifyListeners();
    }
  }

  int get notesCount => _notes.length;

  List<SecureNoteModel> get favoriteNotes =>
      _notes.where((note) => note.isFavorite).toList();
}