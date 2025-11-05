# 🛒 ShopEase - Flutter E-commerce Web App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-039BE5?style=for-the-badge&logo=Firebase&logoColor=white)
![Material Design](https://img.shields.io/badge/Material%20Design-757575?style=for-the-badge&logo=material-design&logoColor=white)

**A modern, responsive e-commerce web application built with Flutter Web**

[🚀 Live Demo](https://shiva9756ss-tech.github.io/shopease) • [📱 Features](#-features) • [🛠️ Installation](#️-installation) • [📖 Documentation](#-documentation)

</div>

## 📋 Overview

ShopEase is a fully functional e-commerce web application showcasing modern Flutter web development practices. Built with clean architecture, responsive design, and professional UI/UX, it demonstrates real-world e-commerce features including product management, shopping cart, user authentication, and payment integration.

## ✨ Features

### 🏪 **Core E-commerce Features**
- **Product Catalog**: Browse products with search and category filtering
- **Shopping Cart**: Add/remove items with quantity management
- **Checkout Flow**: Complete purchase process with form validation
- **User Authentication**: Login/signup system ready for Firebase integration
- **Admin Dashboard**: Product management interface (Password: `admin123`)

### 🎨 **UI/UX Excellence**
- **Responsive Design**: Optimized for mobile, tablet, and desktop
- **Modern UI**: Clean Material Design with custom theming
- **Loading States**: Professional loading indicators and error handling
- **Image Optimization**: Lazy loading with fallback placeholders

### 🔧 **Technical Features**
- **State Management**: Provider pattern for scalable state handling
- **Error Boundaries**: Graceful error handling throughout the app
- **Performance Optimized**: Tree-shaken builds and efficient rendering
- **PWA Ready**: Web manifest and service worker support

## 🛠️ Tech Stack

| Category | Technologies |
|----------|-------------|
| **Frontend** | Flutter Web, Dart, Material Design |
| **State Management** | Provider Pattern |
| **UI Components** | Custom widgets, Responsive layouts |
| **Payment** | Razorpay Integration (Test Mode) |
| **Backend Ready** | Firebase (Auth, Firestore, Storage) |
| **Fonts** | Google Fonts (Poppins) |

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (3.0+)
- Web browser (Chrome recommended)
- Git

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/shiva9756ss-tech/shopease.git
cd shopease
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Enable Flutter Web**
```bash
flutter config --enable-web
```

4. **Run the application**
```bash
flutter run -d chrome
```

### Building for Production
```bash
flutter build web --release
```

## 📖 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── product.dart         # Product data model
├── pages/
│   ├── home_page.dart       # Product catalog page
│   ├── product_details_page.dart
│   ├── cart_page.dart       # Shopping cart
│   ├── checkout_page.dart   # Purchase flow
│   ├── auth_page.dart       # Login/signup
│   └── admin_page.dart      # Admin dashboard
├── services/
│   ├── auth_service.dart    # Authentication logic
│   ├── cart_service.dart    # Cart management
│   ├── product_service.dart # Product data handling
│   └── payment_service.dart # Razorpay integration
├── widgets/
│   ├── nav_bar.dart         # Navigation component
│   ├── product_card.dart    # Product display
│   └── footer.dart          # Footer component
└── utils/
    ├── constants.dart       # App constants
    └── responsive.dart      # Responsive helpers
```

## 🔧 Configuration

### Firebase Setup (Optional)
1. Install Firebase CLI and FlutterFire CLI
2. Run `flutterfire configure`
3. Uncomment Firebase dependencies in `pubspec.yaml`
4. Update service files to use Firebase instead of mock data

### Payment Integration
1. Get Razorpay test keys from [razorpay.com](https://razorpay.com)
2. Replace `rzp_test_your_test_key` in `lib/services/payment_service.dart`
3. Test checkout flow with Razorpay test cards

## 🎯 Features Showcase

### 🏠 Home Page
- Hero section with brand messaging
- Product grid with search functionality
- Responsive layout adapts to screen size
- Professional image loading with fallbacks

### 🛍️ Shopping Experience  
- Product details with high-quality images
- Add to cart functionality
- Cart management with quantity controls
- Secure checkout process

### 👤 User Management
- Clean authentication forms
- Form validation and error handling
- Ready for Firebase Auth integration

### 🔧 Admin Features
- Password-protected admin panel
- Product management interface
- Ready for full CRUD operations

## 🌐 Browser Support

- ✅ Chrome 88+
- ✅ Firefox 85+  
- ✅ Safari 14+
- ✅ Edge 88+

## 📱 Responsive Breakpoints

- **Mobile**: < 600px
- **Tablet**: 600px - 1000px  
- **Desktop**: > 1000px

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design for the design system
- Unsplash/Picsum for placeholder images
- Firebase for backend services

## 📞 Contact

**Shiva Kumar** - [@shiva9756ss-tech](https://github.com/shiva9756ss-tech) - shiva9756ss.tech@gmail.com

Project Link: [https://github.com/shiva9756ss-tech/shopease](https://github.com/shiva9756ss-tech/shopease)

---

<div align="center">

**⭐ Star this repo if you found it helpful! ⭐**

</div>
