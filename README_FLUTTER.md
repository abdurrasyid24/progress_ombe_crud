# Ombe Flutter App

Aplikasi mobile Ombe Coffee dengan fitur autentikasi dan CRUD produk terintegrasi dengan Laravel backend.

## Features

### Authentication
- ✅ Register dengan nama, email, password
- ✅ Login dengan email dan password
- ✅ Logout
- ✅ Auto-login jika sudah pernah login
- ✅ Token-based authentication (Laravel Sanctum)

### User Profile Management
- ✅ View profile dengan data dari API
- ✅ Update profile (nama, email, bio)
- ✅ Upload dan update profile image
- ✅ Delete profile image
- ✅ Delete bio

### Product Management (CRUD)
- ✅ View all products (public)
- ✅ View product detail
- ✅ View my products (hanya produk user yang login)
- ✅ Create new product dengan image upload
- ✅ Update product
- ✅ Delete product
- ✅ Protected routes (harus login untuk CRUD)

## Setup

### Requirements
- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android Studio / VS Code
- Backend API berjalan di `http://127.0.0.1:8000`

### Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Konfigurasi API URL (sudah default ke localhost):
File: `lib/config/api_config.dart`
```dart
static const String baseUrl = 'http://127.0.0.1:8000/api';
```

3. Run app:
```bash
flutter run
```

## Project Structure

```
lib/
├── config/
│   └── api_config.dart          # API endpoints configuration
├── models/
│   └── product_model.dart       # Product & User models
├── services/
│   ├── auth_service.dart        # Authentication service
│   ├── user_service.dart        # User profile service
│   └── product_service.dart     # Product CRUD service
├── pages/
│   ├── login_screen.dart        # Login page
│   ├── create_account_screen.dart # Register page
│   ├── home_screen.dart         # Home/Dashboard
│   ├── profile_edit_page.dart   # Profile view & edit
│   ├── products_list_page.dart  # Product list (all/my products)
│   ├── product_detail_page.dart # Product detail view
│   └── product_form_page.dart   # Create/Edit product form
└── main.dart                    # App entry point dengan auth check
```

## How It Works

### Authentication Flow

1. **App Start**: Check if user has saved token
   - If yes → redirect to Home
   - If no → redirect to Login

2. **Login/Register**: 
   - Send credentials to API
   - Receive token + user data
   - Save token to SharedPreferences
   - Save user data locally
   - Navigate to Home

3. **API Requests**:
   - Get token from SharedPreferences
   - Add to Authorization header: `Bearer {token}`
   - Backend validates token via Sanctum

4. **Logout**:
   - Call logout endpoint
   - Delete token from backend
   - Clear local storage
   - Navigate to Login

### CRUD Products Flow

1. **View Products**:
   - Anyone can view all products (public endpoint)
   - Product shows seller information

2. **Create Product** (Authenticated):
   - User must be logged in
   - Fill form: name, description, price, stock, category, image
   - Upload image to backend
   - Backend saves product with user_id

3. **Update Product** (Authenticated + Owner):
   - Only product owner can edit
   - Backend checks if user_id matches
   - Update fields (image optional)

4. **Delete Product** (Authenticated + Owner):
   - Only product owner can delete
   - Confirmation dialog
   - Backend deletes product and image

### Profile Management

1. **View Profile**:
   - Load data from API
   - Display profile image (if exists)
   - Show bio (if exists)

2. **Edit Profile**:
   - Update name, email, bio
   - Upload new profile image
   - Delete profile image
   - Delete bio

## API Integration

### Token Storage
- Token disimpan di `SharedPreferences` dengan key: `auth_token`
- User data disimpan dengan key: `user_data`

### Image URLs
- Profile images: `http://127.0.0.1:8000/storage/profiles/{filename}`
- Product images: `http://127.0.0.1:8000/storage/products/{filename}`
- Fallback: `https://via.placeholder.com/150`

### Error Handling
- Network errors ditangkap dengan try-catch
- API errors ditampilkan via SnackBar
- Unauthorized (401) → redirect ke Login
- Validation errors ditampilkan di form

## Dependencies

```yaml
dependencies:
  http: ^1.1.0                    # HTTP requests
  shared_preferences: ^2.2.2      # Local storage
  image_picker: ^1.0.7            # Image picker
```

## Testing

### Test Authentication
1. Register akun baru
2. Logout
3. Login dengan akun yang sama
4. Check token tersimpan
5. Restart app → should auto-login

### Test CRUD Products
1. Login sebagai User A
2. Create produk
3. View di "All Products" dan "My Products"
4. Edit produk milik sendiri
5. Try edit produk user lain (should fail)
6. Delete produk milik sendiri
7. Logout

### Test Profile
1. Login
2. Edit profile (update name, bio, image)
3. Delete profile image
4. Delete bio
5. View di homepage (should show updated data)

## Notes

### Backend Harus Running
Pastikan Laravel backend berjalan di `http://127.0.0.1:8000`:
```bash
cd ombe_backend
php artisan serve
```

### CORS Configuration
Backend sudah dikonfigurasi untuk accept requests dari semua origin (development mode).

### Image Upload
- Gunakan `multipart/form-data` untuk upload
- Max file size: 2MB
- Allowed formats: jpeg, png, jpg, gif

### Data Dummy
Semua data dummy sudah dihapus. Aplikasi sepenuhnya menggunakan data dari API backend.
