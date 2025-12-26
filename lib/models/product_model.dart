class Product {
  final int id;
  final int userId;
  final String name;
  final String? description;
  final double price;
  final String? image;
  final int stock;
  final String? category;
  final DateTime createdAt;
  final DateTime updatedAt;
  final User? user;

  // GitHub properties for dummy data
  final String imagePath;
  final double oldPrice;

  Product({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    required this.price,
    this.image,
    required this.stock,
    this.category,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.imagePath = 'assets/images/product_placeholder.png',
    this.oldPrice = 0.0,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      image: json['image'],
      stock: json['stock'] ?? 0,
      category: json['category'],
      createdAt: DateTime.parse(
        json['created_at'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updated_at'] ?? DateTime.now().toIso8601String(),
      ),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'description': description,
      'price': price,
      'image': image,
      'stock': stock,
      'category': category,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get imageUrl {
    if (image != null && image!.isNotEmpty) {
      return 'http://127.0.0.1:8000/storage/$image';
    }
    return 'https://via.placeholder.com/150';
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final String? bio;
  final String? profileImage;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
    this.profileImage,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      bio: json['bio'],
      profileImage: json['profile_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'bio': bio,
      'profile_image': profileImage,
    };
  }

  String get profileImageUrl {
    if (profileImage != null && profileImage!.isNotEmpty) {
      return 'http://127.0.0.1:8000/storage/$profileImage';
    }
    return 'https://via.placeholder.com/150';
  }
}
