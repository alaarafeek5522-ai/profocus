import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../providers/study_note_provider.dart';
import '../models/study_note_model.dart';

class StudyNotesScreen extends StatefulWidget {
  final String title;
  final String type;
  final Color bgColor;
  final Color textColor;

  const StudyNotesScreen({
    super.key,
    required this.title,
    required this.type,
    required this.bgColor,
    required this.textColor,
  });

  @override
  State<StudyNotesScreen> createState() => _StudyNotesScreenState();
}

class _StudyNotesScreenState extends State<StudyNotesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StudyNoteProvider>(
      builder: (context, provider, child) {
        final notes = provider.notes.where((n) {
          if (widget.type == 'study') return n.icon == 'school' || n.color == 'yellow';
          if (widget.type == 'ideas') return n.icon == 'lightbulb' || n.color == 'dark';
          if (widget.type == 'quotes') return n.icon == 'quote' || n.color == 'purple';
          return true;
        }).toList();

        return Scaffold(
          backgroundColor: widget.bgColor,
          appBar: AppBar(
            backgroundColor: widget.bgColor,
            elevation: 0,
            title: Text(
              widget.title,
              style: TextStyle(color: widget.textColor),
            ),
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: widget.textColor),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.search, color: widget.textColor.withOpacity(0.6)),
                onPressed: () {},
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Search
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: widget.textColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: widget.textColor.withOpacity(0.1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: widget.textColor.withOpacity(0.4), size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            style: TextStyle(color: widget.textColor),
                            onChanged: (value) => provider.setSearchQuery(value),
                            decoration: InputDecoration(
                              hintText: 'بحث في الملاحظات...',
                              hintStyle: TextStyle(
                                color: widget.textColor.withOpacity(0.3),
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Notes Grid
                Expanded(
                  child: notes.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                widget.type == 'study' ? Icons.school :
                                widget.type == 'ideas' ? Icons.lightbulb : Icons.format_quote,
                                color: widget.textColor.withOpacity(0.2),
                                size: 64,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'لا توجد ملاحظات',
                                style: TextStyle(
                                  color: widget.textColor.withOpacity(0.4),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'اضغط + لإضافة ملاحظة جديدة',
                                style: TextStyle(
                                  color: widget.textColor.withOpacity(0.3),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(16),
                          child: GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.85,
                            ),
                            itemCount: notes.length,
                            itemBuilder: (context, index) {
                              final note = notes[index];
                              return GestureDetector(
                                onTap: () => _showEditNoteDialog(context, provider, note),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: _getNoteColor(note.color),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: widget.textColor.withOpacity(0.1),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 10,
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            _getNoteIcon(note.icon),
                                            color: widget.textColor.withOpacity(0.6),
                                            size: 20,
                                          ),
                                          const Spacer(),
                                          GestureDetector(
                                            onTap: () => provider.removeNote(note.id),
                                            child: Icon(
                                              Icons.more_vert,
                                              color: widget.textColor.withOpacity(0.3),
                                              size: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        note.title,
                                        style: TextStyle(
                                          color: widget.textColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 8),
                                      Expanded(
                                        child: Text(
                                          note.content,
                                          style: TextStyle(
                                            color: widget.textColor.withOpacity(0.7),
                                            fontSize: 12,
                                            height: 1.5,
                                          ),
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        '${note.updatedAt.day}/${note.updatedAt.month}',
                                        style: TextStyle(
                                          color: widget.textColor.withOpacity(0.4),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ).animate().fadeIn(delay: (index * 80).ms).scale();
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
          floatingActionButton: Container(
            decoration: BoxDecoration(
              color: widget.type == 'study' ? const Color(0xFF8b7355) :
                     widget.type == 'ideas' ? AppTheme.accentOrange : AppTheme.accentPink,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 15,
                ),
              ],
            ),
            child: FloatingActionButton(
              onPressed: () => _showAddNoteDialog(context, provider),
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        );
      },
    );
  }

  Color _getNoteColor(String color) {
    switch (color) {
      case 'yellow':
        return const Color(0xFFf5e6c8);
      case 'dark':
        return const Color(0xFF2d2d2d);
      case 'purple':
        return const Color(0xFF1a1a2e);
      case 'green':
        return const Color(0xFF1a2e1a);
      case 'blue':
        return const Color(0xFF1a1a3e);
      default:
        return const Color(0xFFf5e6c8);
    }
  }

  IconData _getNoteIcon(String icon) {
    switch (icon) {
      case 'school':
        return Icons.school;
      case 'lightbulb':
        return Icons.lightbulb;
      case 'quote':
        return Icons.format_quote;
      case 'book':
        return Icons.book;
      default:
        return Icons.edit;
    }
  }

  void _showAddNoteDialog(BuildContext context, StudyNoteProvider provider) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: widget.bgColor,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: widget.textColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'ملاحظة جديدة',
                style: TextStyle(
                  color: widget.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: titleController,
                style: TextStyle(color: widget.textColor),
                decoration: InputDecoration(
                  hintText: 'العنوان',
                  hintStyle: TextStyle(color: widget.textColor.withOpacity(0.4)),
                  filled: true,
                  fillColor: widget.textColor.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                style: TextStyle(color: widget.textColor),
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'اكتب ملاحظتك هنا...',
                  hintStyle: TextStyle(color: widget.textColor.withOpacity(0.4)),
                  filled: true,
                  fillColor: widget.textColor.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  if (titleController.text.isNotEmpty) {
                    provider.addNote(StudyNote(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: titleController.text,
                      content: contentController.text,
                      color: widget.type == 'study' ? 'yellow' :
                             widget.type == 'ideas' ? 'dark' : 'purple',
                      icon: widget.type == 'study' ? 'school' :
                            widget.type == 'ideas' ? 'lightbulb' : 'quote',
                    ));
                    Navigator.pop(context);
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: widget.type == 'study' ? const Color(0xFF8b7355) :
                           widget.type == 'ideas' ? AppTheme.accentOrange : AppTheme.accentPink,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'حفظ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showEditNoteDialog(BuildContext context, StudyNoteProvider provider, StudyNote note) {
    final titleController = TextEditingController(text: note.title);
    final contentController = TextEditingController(text: note.content);

    showModalBottomSheet(
      context: context,
      backgroundColor: widget.bgColor,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: widget.textColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'تعديل الملاحظة',
                style: TextStyle(
                  color: widget.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: titleController,
                style: TextStyle(color: widget.textColor),
                decoration: InputDecoration(
                  hintText: 'العنوان',
                  hintStyle: TextStyle(color: widget.textColor.withOpacity(0.4)),
                  filled: true,
                  fillColor: widget.textColor.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                style: TextStyle(color: widget.textColor),
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'اكتب ملاحظتك هنا...',
                  hintStyle: TextStyle(color: widget.textColor.withOpacity(0.4)),
                  filled: true,
                  fillColor: widget.textColor.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        provider.removeNote(note.id);
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: AppTheme.accentRed.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'حذف',
                          style: TextStyle(
                            color: AppTheme.accentRed,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (titleController.text.isNotEmpty) {
                          provider.updateNote(
                            note.id,
                            title: titleController.text,
                            content: contentController.text,
                          );
                          Navigator.pop(context);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: widget.type == 'study' ? const Color(0xFF8b7355) :
                                 widget.type == 'ideas' ? AppTheme.accentOrange : AppTheme.accentPink,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'حفظ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
