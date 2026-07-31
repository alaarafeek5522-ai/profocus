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
  final Color accentColor;

  const StudyNotesScreen({
    super.key,
    required this.title,
    required this.type,
    required this.bgColor,
    required this.textColor,
    required this.accentColor,
  });

  @override
  State<StudyNotesScreen> createState() => _StudyNotesScreenState();
}

class _StudyNotesScreenState extends State<StudyNotesScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  bool _isEditing = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StudyNoteProvider>(
      builder: (context, provider, child) {
        final notes = provider.notes.where((n) {
          if (widget.type == 'study') return n.icon == 'school' || n.color == 'yellow';
          if (widget.type == 'ideas') return n.icon == 'lightbulb' || n.color == 'green';
          if (widget.type == 'tasks') return n.icon == 'check' || n.color == 'green';
          if (widget.type == 'quotes') return n.icon == 'quote' || n.color == 'purple';
          return true;
        }).toList();

        return Scaffold(
          backgroundColor: const Color(0xFF0d0d0d),
          appBar: AppBar(
            backgroundColor: const Color(0xFF0d0d0d),
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: widget.accentColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              widget.title,
              style: TextStyle(
                color: widget.accentColor,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(Icons.push_pin_outlined, color: widget.accentColor),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.lock_outline, color: widget.accentColor),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.more_vert, color: widget.accentColor),
                onPressed: () {},
              ),
            ],
          ),
          body: SafeArea(
            child: notes.isEmpty || _isEditing
                ? _buildEditor()
                : _buildNotesList(notes),
          ),
          bottomNavigationBar: _isEditing
              ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0d0d0d),
                    border: Border(
                      top: BorderSide(color: const Color(0xFF2a2a2a)),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildToolbarButton(Icons.check_box_outline_blank, () {}),
                      _buildToolbarButton(Icons.edit, () {}),
                      _buildToolbarButton(Icons.brush, () {}),
                      _buildToolbarButton(Icons.image, () {}),
                      _buildColorDot(const Color(0xFFd4a853)),
                      _buildColorDot(const Color(0xFF4a9b4a)),
                      _buildColorDot(const Color(0xFF4a9bd4)),
                      _buildColorDot(const Color(0xFFd44a9b)),
                    ],
                  ),
                )
              : null,
        );
      },
    );
  }

  Widget _buildEditor() {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Title
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: TextField(
              controller: _titleController,
              style: TextStyle(
                color: widget.accentColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                hintText: 'العنوان',
                hintStyle: TextStyle(
                  color: widget.accentColor.withOpacity(0.3),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          
          // Underline
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.accentColor,
                    widget.accentColor.withOpacity(0.3),
                  ],
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 16),

          // Content with lines
          Expanded(
            child: TextField(
              controller: _contentController,
              style: TextStyle(
                color: const Color(0xFFe0e0e0),
                fontSize: 16,
                height: 2.5,
              ),
              maxLines: null,
              expands: true,
              decoration: InputDecoration(
                hintText: 'اكتب ملاحظاتك هنا...',
                hintStyle: TextStyle(
                  color: const Color(0xFF888888),
                  fontSize: 16,
                  height: 2.5,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              ),
            ),
          ),

          // Save button
          Padding(
            padding: const EdgeInsets.all(20),
            child: GestureDetector(
              onTap: () {
                if (_titleController.text.isNotEmpty) {
                  context.read<StudyNoteProvider>().addNote(StudyNote(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: _titleController.text,
                    content: _contentController.text,
                    color: widget.type == 'study' ? 'yellow' :
                           widget.type == 'ideas' ? 'green' :
                           widget.type == 'tasks' ? 'green' : 'purple',
                    icon: widget.type == 'study' ? 'school' :
                          widget.type == 'ideas' ? 'lightbulb' :
                          widget.type == 'tasks' ? 'check' : 'quote',
                  ));
                  setState(() => _isEditing = false);
                  _titleController.clear();
                  _contentController.clear();
                }
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: widget.accentColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  'حفظ',
                  style: TextStyle(
                    color: widget.type == 'study' ? const Color(0xFF2a2a2a) : Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesList(List<StudyNote> notes) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return GestureDetector(
          onTap: () {
            _titleController.text = note.title;
            _contentController.text = note.content;
            setState(() => _isEditing = true);
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1a1a1a),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.accentColor.withOpacity(0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      widget.type == 'study' ? Icons.school :
                      widget.type == 'ideas' ? Icons.lightbulb :
                      widget.type == 'tasks' ? Icons.checklist : Icons.format_quote,
                      color: widget.accentColor,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        note.title,
                        style: TextStyle(
                          color: widget.accentColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.read<StudyNoteProvider>().removeNote(note.id),
                      child: Icon(
                        Icons.delete_outline,
                        color: const Color(0xFF888888),
                        size: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  note.content,
                  style: const TextStyle(
                    color: Color(0xFFe0e0e0),
                    fontSize: 14,
                    height: 1.5,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  '${note.updatedAt.day}/${note.updatedAt.month}',
                  style: TextStyle(
                    color: const Color(0xFF888888),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: (index * 80).ms);
      },
    );
  }

  Widget _buildToolbarButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF888888), size: 20),
      ),
    );
  }

  Widget _buildColorDot(Color color) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
    );
  }
}
