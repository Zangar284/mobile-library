import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/book.dart';
import '../services/database_service.dart';

class ReaderScreen extends StatefulWidget {
  final Book book;

  const ReaderScreen({required this.book});

  @override
  _ReaderScreenState createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  final ScrollController _scrollController = ScrollController();
  final DatabaseService _dbService = DatabaseService();

  @override
  void initState() {
    super.initState();
    // After the first frame, we could potentially scroll to saved position
  }

  @override
  void dispose() {
    _saveProgress();
    _scrollController.dispose();
    super.dispose();
  }

  void _saveProgress() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll <= 0) return;
    
    final progress = (_scrollController.offset / maxScroll).clamp(0.0, 1.0);
    _dbService.updateProgress(widget.book.id, progress);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5DC), // Parchment color
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.black),
          onPressed: () {
            _saveProgress(); // Ensure progress is saved before popping
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.book.localizedTitle,
          style: GoogleFonts.poppins(color: Colors.black, fontSize: 18),
        ),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            Text(
              widget.book.localizedTitle.toUpperCase(),
              style: GoogleFonts.lora(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'by ${widget.book.localizedAuthor}',
              style: GoogleFonts.lora(
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
            Divider(height: 48, thickness: 1, color: Colors.black26),
            Text(
              widget.book.content,
              style: GoogleFonts.lora(
                fontSize: 18,
                height: 1.8,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
