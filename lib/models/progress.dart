class ReadingProgress {
  final String bookId;
  final String userId;
  final double progress; // 0.0 to 1.0
  final DateTime lastRead;

  ReadingProgress({
    required this.bookId,
    required this.userId,
    required this.progress,
    required this.lastRead,
  });

  factory ReadingProgress.fromMap(Map<String, dynamic> data) {
    return ReadingProgress(
      bookId: data['bookId'] ?? '',
      userId: data['userId'] ?? '',
      progress: (data['progress'] ?? 0.0).toDouble(),
      lastRead: (data['lastRead'] as dynamic)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'bookId': bookId,
      'userId': userId,
      'progress': progress,
      'lastRead': lastRead,
    };
  }
}
