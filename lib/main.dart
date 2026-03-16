import 'package:flutter/material.dart';
import 'screens/ana_sayfa_final.dart';

/// Türkçe: Uygulamayı Başlat
/// Bu, Flutter uygulamasının giriş noktasıdır
void main() {
  runApp(const MiniKatalogApp());
}

/// Türkçe: Mini Katalog E-Ticaret Uygulaması
/// Ana uygulama widget'ı - tema ve temel yapılandırma burada yapılır
class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Türkçe: Uygulama başlığı
      title: 'Mini Katalog E-Ticaret',
      
      // Türkçe: Uygulamayı başlat ve hata mesajlarını gizle
      debugShowCheckedModeBanner: false,
      
      // Türkçe: Uygulama teması
      theme: ThemeData(
        
        primaryColor: Colors.black,
        
        /// Renk şeması - Material 3 tasarımı
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.black,
          brightness: Brightness.light,
        ),
        
        /// Appbar teması
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        /// Buton teması
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        
        /// Text alanı teması
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[100],
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.white),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Colors.white,
              width: 2,
            ),
          ),
        ),
      ),
      
      // Türkçe: Uygulamanın ana ekranı
      home: const AnaSayfa(),
    );
  }
}

