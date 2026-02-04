import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/database_service.dart';
import '../services/auth_service.dart';
import '../services/localization_service.dart';
import '../models/book.dart';
import '../widgets/book_card_vertical.dart';
import '../widgets/glass_container.dart';
import 'book_details_screen.dart';

class MyBooksScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final dbService = DatabaseService();
    final authService = Provider.of<AuthService>(context);
    final loc = Provider.of<LocalizationService>(context);
    final userId = authService.user?.uid;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          loc.translate('my_books'),
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.deepPurple.shade900, Colors.black],
          ),
        ),
        child: userId == null
            ? Center(child: Text('Please login', style: TextStyle(color: Colors.white)))
            : StreamBuilder<List<Book>>(
                stream: dbService.books,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator(color: Colors.white));
                  }
                  
                  final myBooks = snapshot.data?.where((book) => book.favoriteBy.contains(userId)).toList() ?? [];

                  if (myBooks.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: GlassContainer(
                          padding: EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.favorite_border, size: 80, color: Colors.white24),
                              SizedBox(height: 16),
                              Text(loc.translate('no_books'), style: GoogleFonts.poppins(color: Colors.white70)),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.fromLTRB(16, kToolbarHeight + 40, 16, 40),
                    itemCount: myBooks.length,
                    itemBuilder: (context, index) {
                      final book = myBooks[index];
                      return BookCardVertical(
                        book: book,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => BookDetailsScreen(bookId: book.id)),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}
