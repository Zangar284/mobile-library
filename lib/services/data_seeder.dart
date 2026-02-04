import 'package:mobile_library/models/book.dart';
import 'package:mobile_library/services/database_service.dart';

class DataSeeder {
  static final List<Book> initialBooks = [
    Book(
      id: '',
      titles: {
        'en': 'Abai Zholy',
        'kk': 'Абай Жолы',
        'ru': 'Путь Абая',
      },
      authors: {
        'en': 'Mukhtar Auezov',
        'kk': 'Мұхтар Әуезов',
        'ru': 'Мухтар Ауэзов',
      },
      descriptions: {
        'en': 'A classic of Kazakh literature about the life of Abai Kunanbayev.',
        'kk': 'Абай Құнанбаевтың өмірі туралы қазақ әдебиетінің классикасы.',
        'ru': 'Классика казахской литературы о жизни Абая Кунанбаева.',
      },
      genre: 'Fiction',
      imageUrl: 'https://cdn.kaspi.kz/img/m/p/h91/h74/64103175155742.jpg',
      content: 'Шығыс шыңынан атқан таң нұры... Абай өмірінің ұлы жолы осылай басталды.',
    ),
    Book(
      id: '',
      titles: {
        'en': 'The Great Gatsby',
        'kk': 'Ұлы Гэтсби',
        'ru': 'Великий Гэтсби',
      },
      authors: {
        'en': 'F. Scott Fitzgerald',
        'kk': 'Ф. Скотт Фицджеральд',
        'ru': 'Ф. Скотт Фицджеральд',
      },
      descriptions: {
        'en': 'A story of wealth, love, and the American Dream.',
        'kk': 'Байлық, махаббат және американдық арман туралы оқиға.',
        'ru': 'История о богатстве, любви и американской мечте.',
      },
      genre: 'Fiction',
      imageUrl: 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1490528560i/4671.jpg',
      content: 'In my younger and more vulnerable years my father gave me some advice...',
    ),
    Book(
      id: '',
      titles: {
        'en': 'History of Kazakhstan',
        'kk': 'Қазақстан тарихы',
        'ru': 'История Казахстана',
      },
      authors: {
        'en': 'T. Omarbekov',
        'kk': 'Т. Омарбеков',
        'ru': 'Т. Омарбеков',
      },
      descriptions: {
        'en': 'The history of the Kazakh people from ancient times to the present.',
        'kk': 'Қазақ халқының көне заманнан бүгінгі күнге дейінгі тарихы.',
        'ru': 'История казахского народа с древнейших времен до наших дней.',
      },
      genre: 'History',
      imageUrl: 'https://cdn.kaspi.kz/img/m/p/h83/h87/63914144415774.jpg',
      content: 'Қазақ халқының тарихы өте тереңде жатыр...',
    ),
    Book(
      id: '',
      titles: {
        'en': 'Clean Code',
        'kk': 'Таза код',
        'ru': 'Чистый код',
      },
      authors: {
        'en': 'Robert C. Martin',
        'kk': 'Роберт Мартин',
        'ru': 'Роберт Мартин',
      },
      descriptions: {
        'en': 'A Handbook of Agile Software Craftsmanship.',
        'kk': 'Agile бағдарламалық жасақтама шеберлігінің анықтамалығы.',
        'ru': 'Руководство по созданию чистого кода.',
      },
      genre: 'IT',
      imageUrl: 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1436202607i/3735293.jpg',
      content: 'Writing clean code is what you must do to become a professional developer...',
    ),
  ];

  static Future<void> seedData() async {
    final dbService = DatabaseService();
    
    final currentBooks = await dbService.books.first;
    // Map existing titles by English title for easier duplicate check
    final existingTitles = currentBooks.map((b) => b.titles['en']?.toLowerCase() ?? '').toSet();

    for (var book in initialBooks) {
      final titleEn = book.titles['en']?.toLowerCase() ?? '';
      if (!existingTitles.contains(titleEn)) {
        await dbService.addBook(book);
        print('Seeded: $titleEn');
      } else {
        print('Skipped: $titleEn (already exists)');
      }
    }
  }
}
