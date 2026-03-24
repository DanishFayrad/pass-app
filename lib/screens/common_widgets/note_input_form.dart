import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../utils/colors.dart';
import '../../providers/secure_note_provider.dart';
import '../../models/secure_note_model.dart';

class NoteInputForm extends StatefulWidget {
  final SecureNoteModel? note;
  final Function(bool)? onSave;

  const NoteInputForm({
    super.key,
    this.note,
    this.onSave,
  });

  @override
  State<NoteInputForm> createState() => NoteInputFormState();
}

class NoteInputFormState extends State<NoteInputForm> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  bool _isFavorite = false;

  static const int contentLimit = 1000;

  String? titleError;
  String? contentError;

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
      _isFavorite = widget.note!.isFavorite;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  bool validateAndSave() {
    setState(() {
      titleError = null;
      contentError = null;
    });

    if (_titleController.text.trim().isEmpty) {
      setState(() {
        titleError = "Title is required";
      });
      return false;
    }

    if (_contentController.text.trim().isEmpty) {
      setState(() {
        contentError = "Description is required";
      });
      return false;
    }

    if (_contentController.text.length > contentLimit) {
      setState(() {
        contentError = "Description cannot exceed $contentLimit characters";
      });
      return false;
    }

    final provider = Provider.of<SecureNoteProvider>(context, listen: false);

    if (widget.note == null) {
      provider.addNote(
        title: _titleController.text,
        content: _contentController.text,
        isFavorite: _isFavorite,
      );
    } else {
      provider.updateNote(
        id: widget.note!.id,
        title: _titleController.text,
        content: _contentController.text,
        isFavorite: _isFavorite,
      );
    }

    if (widget.onSave != null) {
      widget.onSave!(true);
    }

    return true;
  }

  bool validate() {
    return _titleController.text.isNotEmpty &&
        _contentController.text.isNotEmpty;
  }

  String get title => _titleController.text;

  String get content => _contentController.text;

  bool get isFavorite => _isFavorite;

  void toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(4),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0x38000000),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: titleError != null
                    ? Colors.red
                    : Colors.white.withOpacity(0.07),
                width: 1,
              ),
            ),
            child: TextField(
              controller: _titleController,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: 'Title',
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.3),
                  fontSize: 16,
                ),
                contentPadding: const EdgeInsets.all(14),
                border: InputBorder.none,
              ),
              onChanged: (value) {
                setState(() {
                  if (value.isNotEmpty) {
                    titleError = null;
                  }
                });
              },
            ),
          ),

          if (titleError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  titleError!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 13,
                  ),
                ),
              ),
            ),

          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.22),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: contentError != null
                    ? Colors.red
                    : Colors.white.withOpacity(0.07),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _contentController,
                  maxLength: contentLimit,
                  maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  maxLines: 40,
                  minLines: 8, // longer field
                  decoration: InputDecoration(
                    hintText: 'Type your notes',
                    counterText: "",
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.3),
                      fontSize: 16,
                    ),
                    contentPadding: const EdgeInsets.all(14),
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    setState(() {
                      if (value.isNotEmpty && value.length <= contentLimit) {
                        contentError = null;
                      }
                    });
                  },
                ),

                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${_contentController.text.length}/$contentLimit',
                        style: TextStyle(
                          color: _contentController.text.length > 900
                              ? Colors.orange
                              : Colors.white.withOpacity(0.5),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          if (contentError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  contentError!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}