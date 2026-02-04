import 'package:flutter/material.dart';
import '../models/book.dart';

class LocalizationService with ChangeNotifier {
  String _currentLanguage = 'ru';

  String get currentLanguage => _currentLanguage;

  void setLanguage(String lang) {
    _currentLanguage = lang;
    Book.currentLang = lang;
    notifyListeners();
  }

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'login': 'Login',
      'register': 'Register',
      'email': 'Email',
      'password': 'Password',
      'welcome': 'Library',
      'search': 'Search books...',
      'read_now': 'Read Now',
      'my_books': 'Reading List',
      'profile': 'Profile',
      'logout': 'Logout',
      'favorites': 'Favorites',
      'language': 'Language',
      'no_books': 'No books found',
      'genres': 'Categories',
      'all': 'All',
      'All': 'All',
      'Other': 'Other',
      // Genre mapping
      'Fiction': 'Fiction',
      'Science': 'Science & Education',
      'History': 'History',
      'IT': 'IT Technologies',
      'Psychology': 'Psychology',
    },
    'ru': {
      'login': 'Вход',
      'register': 'Регистрация',
      'email': 'Электронная почта',
      'password': 'Пароль',
      'welcome': 'Библиотека',
      'search': 'Поиск книг...',
      'read_now': 'Читать',
      'my_books': 'Мои книги',
      'profile': 'Профиль',
      'logout': 'Выйти',
      'favorites': 'Избранное',
      'language': 'Язык',
      'no_books': 'Книг не найдено',
      'genres': 'Категории',
      'all': 'Все',
      'All': 'Все',
      'Other': 'Прочее',
      // Genre mapping
      'Fiction': 'Художественная литература',
      'Science': 'Наука и образование',
      'History': 'История',
      'IT': 'IT технологии',
      'Psychology': 'Психология',
    },
    'kk': {
      'login': 'Кіру',
      'register': 'Тіркелу',
      'email': 'Электрондық пошта',
      'password': 'Құпия сөз',
      'welcome': 'Кітапхана',
      'search': 'Кітаптарды іздеу...',
      'read_now': 'Оқу',
      'my_books': 'Менің кітаптарым',
      'profile': 'Профиль',
      'logout': 'Шығу',
      'favorites': 'Таңдаулылар',
      'language': 'Тіл',
      'no_books': 'Кітаптар табылмады',
      'genres': 'Санаттар',
      'all': 'Барлығы',
      'All': 'Барлығы',
      'Other': 'Басқа',
      // Genre mapping
      'Fiction': 'Көркем әдебиет',
      'Science': 'Ғылым және білім',
      'History': 'Тарих',
      'IT': 'IT технологиялар',
      'Psychology': 'Психология',
    },
  };

  String translate(String key) {
    return _localizedValues[_currentLanguage]?[key] ?? key;
  }
}
