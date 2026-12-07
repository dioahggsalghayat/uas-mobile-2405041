import 'package:flutter/foundation.dart';

import '../models/product.dart';

class ProductRepository extends ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Keripik Pisang Cokelat',
      category: 'Makanan',
      price: 18000,
      description: 'Keripik pisang renyah dengan balutan cokelat premium. Dibuat segar oleh UMKM lokal.',
      imageUrl:
          'https://images.unsplash.com/photo-1587132137056-bfbf0166836e?w=800',
    ),
    Product(
      id: '2',
      name: 'Kopi Arabika Gayo',
      category: 'Minuman',
      price: 65000,
      description: 'Biji kopi Arabika pilihan dari dataran tinggi Gayo, beraroma khas dan diproses secara alami.',
      imageUrl:
          'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=800',
    ),
    Product(
      id: '3',
      name: 'Tas Anyaman Rotan',
      category: 'Kerajinan',
      price: 125000,
      description: 'Tas rotan buatan tangan dengan material alami dan desain yang cocok untuk kegiatan sehari-hari.',
      imageUrl:
          'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=800',
    ),
    Product(
      id: '4',
      name: 'Sambal Bawang Bu Rini',
      category: 'Makanan',
      price: 25000,
      description: 'Sambal bawang rumahan dengan cabai segar. Pedas gurih dan tanpa bahan pengawet.',
      imageUrl:
          'https://images.unsplash.com/photo-1603105037880-880cd4edfb0d?w=800',
    ),
  ];

  List<Product> get products => List.unmodifiable(_products);

  void add(Product product) {
    _products.insert(0, product);
    notifyListeners();
  }

  void update(Product product) {
    final index = _products.indexWhere((item) => item.id == product.id);
    if (index != -1) {
      final current = _products[index];
      current.name = product.name;
      current.category = product.category;
      current.price = product.price;
      current.description = product.description;
      current.imageUrl = product.imageUrl;
      notifyListeners();
    }
  }

  void delete(String id) {
    _products.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}
