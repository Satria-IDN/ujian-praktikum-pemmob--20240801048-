class AppConstants {
  AppConstants._();

  // Identitas Mahasiswa (NIM Genap - akhir 8)
  static const String studentName = 'Satria Wijaya';
  static const String studentNim = '20240801048';
  static const String studentClass = 'KH001 - Kelompok 3';
  static const String studentCampus = 'Universitas Esa Unggul';

  // Koordinat fallback kampus (Universitas Esa Unggul Bekasi)
  static const double fallbackLatitude = -6.1859;
  static const double fallbackLongitude = 106.7800;

  // Endpoint REST API
  static const String apiBaseUrl = 'https://jsonplaceholder.typicode.com';
  static const String getBooksEndpoint = '$apiBaseUrl/posts?_limit=5';
  static const String postBookEndpoint = '$apiBaseUrl/posts';
  static String deleteBookEndpoint(int id) => '$apiBaseUrl/posts/$id';

  // Koleksi Firebase Firestore
  static const String firestoreBooksCollection = 'books';
}
