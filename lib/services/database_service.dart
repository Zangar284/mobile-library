import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/book.dart';
import '../models/progress.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Stream of all books
  Stream<List<Book>> get books {
    return _db.collection('books').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Book.fromMap(doc.data(), doc.id)).toList());
  }

  // Get single book
  Future<Book> getBook(String id) async {
    var doc = await _db.collection('books').doc(id).get();
    return Book.fromMap(doc.data()!, doc.id);
  }

  // Add book (useful for initial data upload)
  Future<void> addBook(Book book) async {
    await _db.collection('books').add(book.toMap());
  }

  // Toggle Favorite
  Future<void> toggleFavorite(String bookId, String userId, bool isFavorite) async {
    if (isFavorite) {
      await _db.collection('books').doc(bookId).update({
        'favoriteBy': FieldValue.arrayUnion([userId])
      });
    } else {
      await _db.collection('books').doc(bookId).update({
        'favoriteBy': FieldValue.arrayRemove([userId])
      });
    }
  }

  // Reading Progress methods
  Future<void> updateProgress(String bookId, double progress) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final progressId = '${user.uid}_$bookId';
    await _db.collection('progress').doc(progressId).set({
      'bookId': bookId,
      'userId': user.uid,
      'progress': progress,
      'lastRead': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Stream<ReadingProgress?> getProgress(String bookId) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return Stream.value(null);

    final progressId = '${user.uid}_$bookId';
    return _db.collection('progress').doc(progressId).snapshots().map((snapshot) {
      if (snapshot.exists && snapshot.data() != null) {
        return ReadingProgress.fromMap(snapshot.data()!);
      }
      return null;
    });
  }
}
