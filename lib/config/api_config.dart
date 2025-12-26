class ApiConfig {
  // Use 10.0.2.2 for Android Emulator to access host machine
  // Use your laptop IP (e.g., 192.168.x.x) for physical device
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // Auth endpoints
  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String logout = '$baseUrl/logout';
  static const String profile = '$baseUrl/profile';

  // User endpoints
  static const String updateProfile = '$baseUrl/profile/update';
  static const String updatePassword = '$baseUrl/profile/password';
  static const String deleteProfileImage = '$baseUrl/profile/image';
  static const String deleteBio = '$baseUrl/profile/bio';

  // Product endpoints
  static const String products = '$baseUrl/products';
  static const String myProducts = '$baseUrl/my-products';

  // Category endpoints
  static const String categories = '$baseUrl/categories';

  static String productDetail(int id) => '$baseUrl/products/$id';
  static String updateProduct(int id) => '$baseUrl/products/$id';
  static String deleteProduct(int id) => '$baseUrl/products/$id';
}
