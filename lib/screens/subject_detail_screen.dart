
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rank_rusher/screens/quiz_screen.dart';

class SubjectDetailScreen extends StatelessWidget {
  final Map<String, dynamic> subject;

  const SubjectDetailScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    final chapters = (subject['chapters'] as List<dynamic>?)
            ?.map((c) => c as Map<String, dynamic>)
            .toList() ??
        [];

    return Scaffold(
      appBar: AppBar(
        title: Text(subject['title'] ?? 'Subject Details'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chapters',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 15),
            if (chapters.isEmpty)
              const Center(
                child: Text('No chapters available for this subject.'),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: chapters.length,
                  itemBuilder: (context, index) {
                    final chapter = chapters[index];
                    return _buildChapterCard(context, chapter);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildChapterCard(BuildContext context, Map<String, dynamic> chapter) {
    final questions = (chapter['questions'] as List<dynamic>?)
            ?.map((q) => q as Map<String, dynamic>)
            .toList() ??
        [];

    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: Colors.deepPurple.withOpacity(0.1),
          child: Text(
            (chapter['id'] ?? '0').toString(),
            style: GoogleFonts.poppins(
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          chapter['title'] ?? 'No Title',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text('${questions.length} Questions'),
        trailing: const Icon(Icons.play_circle_fill, color: Colors.deepPurple, size: 30),
        onTap: () {
          if (questions.isNotEmpty) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => QuizScreen(
                  questions: questions,
                  quizTitle: chapter['title'] ?? 'Quiz',
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('No questions available for this chapter yet.'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
      ),
    );
  }
}
