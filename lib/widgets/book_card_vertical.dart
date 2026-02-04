import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/book.dart';
import '../services/database_service.dart';

class BookCardVertical extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookCardVertical({required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        margin: EdgeInsets.only(right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'book_cover_${book.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: book.imageUrl,
                  height: 180,
                  width: 130,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: Colors.white10),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.white.withOpacity(0.05),
                    child: Center(
                      child: Icon(Icons.broken_image_outlined, color: Colors.white10, size: 40),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
            Text(
              book.localizedTitle,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              book.localizedAuthor,
              style: GoogleFonts.poppins(
                color: Colors.white54,
                fontSize: 11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            StreamBuilder(
              stream: DatabaseService().getProgress(book.id),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data == null) return SizedBox();
                final progress = snapshot.data!.progress;
                if (progress <= 0) return SizedBox();
                
                return Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white10,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                        minHeight: 3,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: TextStyle(color: Colors.white38, fontSize: 9),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
