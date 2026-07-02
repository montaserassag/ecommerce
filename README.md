
## هيكل المشروع
```
lib/
├── main.dart                    # نقطة البداية + التنقل السفلي
├── models/product.dart          # نموذج المنتج + البيانات
├── providers/
│   ├── cart_provider.dart       # حالة السلة (ChangeNotifier)
│   └── favorites_provider.dart  # حالة المفضلة (ChangeNotifier)
├── screens/
│   ├── home_screen.dart         # عروض اليوم + الشائع
│   ├── favorites_screen.dart    # المنتجات المحفوظة
│   ├── cart_screen.dart         # السلة مع التحكم بالكميات
│   └── categories_screen.dart   # شبكة الفئات
└── widgets/
    ├── deal_card.dart           # بطاقة العرض المدمجة
    └── trending_tile.dart       # صف المنتج الشائع
```
