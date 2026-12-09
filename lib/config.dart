class AppConfig {
  static const String studentName = 'Satria Wijaya';
  static const String studentNim = '20240801048';
  static const String studentCampus = 'Universitas Esa Unggul Bekasi';

  static const double fallbackLatitude = -6.1859;
  static const double fallbackLongitude = 106.7800;

  static const String apiBaseUrl = 'https://jsonplaceholder.typicode.com';
  static const String getBooksUrl = '$apiBaseUrl/posts?_limit=5';
  static const String postBookUrl = '$apiBaseUrl/posts';
  static String deleteBookUrl(int id) => '$apiBaseUrl/posts/$id';

  static const String booksCollection = 'books';
}
