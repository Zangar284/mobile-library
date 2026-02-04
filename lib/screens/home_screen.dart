import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/database_service.dart';
import '../services/localization_service.dart';
import '../services/data_seeder.dart';
import '../models/book.dart';
import '../widgets/book_card_vertical.dart';
import '../widgets/glass_container.dart';
import 'book_details_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final dbService = DatabaseService();
    final loc = Provider.of<LocalizationService>(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          loc.translate('welcome'),
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/my_books'),
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.deepPurple.shade900, Colors.blue.shade900, Colors.black],
          ),
        ),
        child: StreamBuilder<List<Book>>(
          stream: dbService.books,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator(color: Colors.white));
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: GlassContainer(
                    padding: EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.library_books_outlined, size: 80, color: Colors.white24),
                        SizedBox(height: 16),
                        Text(
                          loc.translate('no_books'),
                          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Your library is currently empty. Press the button below to load the initial collection.',
                          style: GoogleFonts.poppins(color: Colors.white38, fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 32),
                        ElevatedButton.icon(
                          onPressed: () async => await DataSeeder.seedData(),
                          icon: Icon(Icons.cloud_download_outlined),
                          label: Text('LOAD LIBRARY', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white.withOpacity(0.1),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            final allBooks = snapshot.data!;
            
            // Simple optimization: only recalculate categories if book count changes
            final categories = allBooks.map((b) => b.genre).toSet().toList();

            // Filter by search if active
            final filteredBooks = allBooks.where((book) {
              return book.localizedTitle.toLowerCase().contains(_searchQuery) ||
                     book.localizedAuthor.toLowerCase().contains(_searchQuery);
            }).toList();

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: kToolbarHeight + 40)),
                
                // Search Bar
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: GlassContainer(
                      opacity: 0.1,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        onChanged: (value) => setState(() => _searchQuery = value.toLowerCase()),
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: loc.translate('search'),
                          hintStyle: TextStyle(color: Colors.white54),
                          prefixIcon: Icon(Icons.search, color: Colors.white54),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),

                if (_searchQuery.isNotEmpty)
                  SliverPadding(
                    padding: EdgeInsets.all(16),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final book = filteredBooks[index];
                          return BookCardVertical(
                            book: book,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => BookDetailsScreen(bookId: book.id)),
                            ),
                          );
                        },
                        childCount: filteredBooks.length,
                      ),
                    ),
                  )
                else
                  ...categories.map((category) {
                    final categoryBooks = allBooks.where((b) => b.genre == category).toList();
                    if (categoryBooks.isEmpty) return SliverToBoxAdapter(child: SizedBox());

                    return SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  loc.translate(category),
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Icon(Icons.arrow_forward, color: Colors.white54, size: 20),
                              ],
                            ),
                          ),
                          Container(
                            height: 260,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              itemCount: categoryBooks.length,
                              itemBuilder: (context, index) {
                                final book = categoryBooks[index];
                                return BookCardVertical(
                                  book: book,
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => BookDetailsScreen(bookId: book.id)),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                
                SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _navIcon(Icons.home, true),
            GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/my_books'),
                child: _navIcon(Icons.menu_book, false)),
            GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/profile'),
                child: _navIcon(Icons.person, false)),
          ],
        ),
      ),
    );
  }

  Widget _navIcon(IconData icon, bool active) {
    return Icon(
      icon,
      color: active ? Colors.white : Colors.white38,
      size: 28,
    );
  }
}
