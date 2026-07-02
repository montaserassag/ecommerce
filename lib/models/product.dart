import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final double originalPrice;
  final int discount;
  final IconData iconData;
  final Color accent;
  final String stock;
  final bool isDeals;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.iconData,
    required this.accent,
    required this.stock,
    this.isDeals = true,
  });
}

const List<Product> kProducts = [
  Product(id: 1, name: 'Aura Noise-Cancel Headphones', category: 'Electronics', price: 149.99, originalPrice: 249.99, discount: 40, iconData: Icons.headphones, accent: Color(0xFFE85C4A), stock: '11 left'),
  Product(id: 2, name: 'Nova Smart Watch Series 6',    category: 'Electronics', price: 129.99, originalPrice: 489.99, discount: 30, iconData: Icons.watch,       accent: Color(0xFF4A8FE8), stock: '9 left'),
  Product(id: 3, name: 'Luro Leather Crossbody Bag',   category: 'Fashion',     price: 59.99,  originalPrice: 149.99, discount: 40, iconData: Icons.shopping_bag, accent: Color(0xFFE8B84A), stock: '6hr left'),
  Product(id: 4, name: 'Velvet Bloom Perfume',          category: 'Perfumes',    price: 74.99,  originalPrice: 119.99, discount: 30, iconData: Icons.spa,          accent: Color(0xFF9B59B6), stock: '7h 25m left'),
  Product(id: 5, name: 'Minimal Snooker Edition',       category: 'Fashion',     price: 89.99,  originalPrice: 129.99, discount: 30, iconData: Icons.style,        accent: Color(0xFFE85C4A), stock: '2h 24m left', isDeals: false),
  Product(id: 6, name: 'SportTrack Pro Watch',          category: 'Sports',      price: 199.99, originalPrice: 299.99, discount: 33, iconData: Icons.directions_run,accent: Color(0xFF2ECC71), stock: '12 left',     isDeals: false),
  Product(id: 7, name: 'TechPro Wireless Earbuds',      category: 'Electronics', price: 49.99,  originalPrice: 89.99,  discount: 44, iconData: Icons.headset,      accent: Color(0xFF1ABC9C), stock: '20 left',     isDeals: false),
  Product(id: 8, name: 'Rose Gold Bracelet Set',        category: 'Fashion',     price: 39.99,  originalPrice: 69.99,  discount: 43, iconData: Icons.local_offer,  accent: Color(0xFFE91E63), stock: '5 left',      isDeals: false),
];

const Map<String, Color> kCategoryColors = {
  'Electronics': Color(0xFF4A9DE8),
  'Fashion':     Color(0xFFE91E63),
  'Sports':      Color(0xFF2ECC71),
  'Perfumes':    Color(0xFF9B59B6),
  'Backset':     Color(0xFFFF9800),
  'Others':      Color(0xFF607D8B),
};

// App Color Constants
const kBgColor     = Color(0xFF0C0F1C);
const kCardColor   = Color(0xFF131826);
const kBorderColor = Color(0xFF1D2640);
const kTextPrimary = Color(0xFFE8EAF6);
const kTextSecond  = Color(0xFF6B7A99);
const kAccent      = Color(0xFF00C8FF);
const kGold        = Color(0xFFF5C518);
const kRed         = Color(0xFFE85C4A);
const kGreen       = Color(0xFF4CAF50);
