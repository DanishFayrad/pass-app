import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../utils/colors.dart';
import '../../../providers/secure_note_provider.dart';
import '../../../models/secure_note_model.dart';
import '../../common_widgets/custom_app_bar.dart';
import '../../common_widgets/custom_divider.dart';
import '../../common_widgets/custom_button.dart';
import 'widgets/empty_state_widget.dart';
import '../SCREEN2/note_add_screen.dart';
import '../SCREEN3/note_update_screen.dart';
import 'widgets/note_details_dialog.dart';
import '../../credit_card/SCREEN1/credit_list_screen.dart';

class NoteListScreen extends StatelessWidget {
  const NoteListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Consumer<SecureNoteProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                CustomAppBar(
                  title: 'Secure Notes',
                  onBackPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreditListScreen(),
                      ),
                    );
                  },
                  rightButtonText: 'Pro',
                ),
                const CustomDivider(),
                Expanded(
                  child: provider.notes.isEmpty
                      ? const EmptyStateWidget()
                      : _buildNoteList(provider),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: CustomButton(
                    text: 'New Note',
                    icon: Icons.add,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NoteAddScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildNoteList(SecureNoteProvider provider) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 35, bottom: 16, left: 15, right: 15),
      itemCount: provider.notes.length,
      itemBuilder: (context, index) {
        final note = provider.notes[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.22),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.07),
              width: 1,
            ),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.only(
              left: 12,
              right: 8,
              top: 5,
              bottom: 5,
            ),
            leading: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withOpacity(0.07),
                ),
              ),
              child: Center(
                child: ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    AppColors.buttonBlue,
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    'assets/images/note.png',
                    width: 24,
                    height: 24,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.note_alt,
                        color: AppColors.buttonBlue,
                        size: 22,
                      );
                    },
                  ),
                ),
              ),
            ),

            title: Text(
              note.title,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () async {
                    await provider.toggleFavorite(note.id);
                  },
                  child: Icon(
                    note.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: note.isFavorite
                        ? Colors.red
                        : Colors.white.withOpacity(0.6),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 0),

                GestureDetector(
                  onTapDown: (details) async {
                    final selected = await showMenu(
                      context: context,
                      position: RelativeRect.fromLTRB(
                        details.globalPosition.dx,
                        details.globalPosition.dy,
                        0,
                        0,
                      ),
                      color: AppColors.containerBg,
                      items: [
                        const PopupMenuItem(
                          value: 'details',
                          height: 40,
                          child: Row(
                            children: [
                              Icon(Icons.info, color: AppColors.buttonBlue, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'View Details',
                                style: TextStyle(color: AppColors.textWhite),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'edit',
                          height: 40,
                          child: Row(
                            children: [
                              Icon(Icons.edit, color: AppColors.buttonBlue, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Edit Note',
                                style: TextStyle(color: AppColors.textWhite),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          height: 40,
                          child: Row(
                            children: [
                              Icon(Icons.delete, color: Colors.red, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Delete',
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

                    if (selected == 'details') {
                      _showNoteDetails(context, note, index);
                    } else if (selected == 'edit') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NoteUpdateScreen(
                            note: note,
                          ),
                        ),
                      );
                    } else if (selected == 'delete') {
                      _showDeleteDialog(context, note, provider);
                    }
                  },
                  child: Icon(
                    Icons.more_vert,
                    color: Colors.white.withOpacity(0.6),
                    size: 21,
                  ),
                ),
              ],
            ),

            onTap: () {
              _showNoteDetails(context, note, index);
            },
          ),
        );
      },
    );
  }

  void _showNoteDetails(BuildContext context, SecureNoteModel note, int index) {
    showDialog(
      context: context,
      builder: (ctx) => NoteDetailsDialog(
        note: note,
        index: index,
      ),
    );
  }

  void _showDeleteDialog(
      BuildContext context,
      SecureNoteModel note,
      SecureNoteProvider provider,
      ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.containerBg,
        title: const Text(
          'Delete Note',
          style: TextStyle(color: AppColors.textWhite, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Are you sure you want to delete "${note.title}"?',
          style: const TextStyle(color: AppColors.textGrey, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textGrey),
            ),
          ),
          TextButton(
            onPressed: () {
              provider.deleteNote(note.id);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Note deleted successfully',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}