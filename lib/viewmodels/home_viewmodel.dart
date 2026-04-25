import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/product_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final ProductRepository _repository;

  HomeViewModel({ProductRepository? repository}) 
      : _repository = repository ?? ProductRepository() {
    loadData();
  }

  bool isLoading = true;
  int selectedCategoryIndex = 0;
  
  final List<String> categories = ['All', 'Rings', 'Necklaces', 'Earrings', 'Bracelets', 'Watches'];

  List<Product> _allProducts = [];
  List<Product> filteredProducts = [];

  final List<Map<String, dynamic>> newArrivals = [
    {
      'imageUrl': 'https://zerakijewels.com/cdn/shop/files/MKR01565_e55d179a-7e70-475b-81ea-c926febe1574.jpg?v=1774349930&width=4000',
      'name': 'Zeraki Ring',
      'price': '\$4,100',
      'color': 0xFF7A5C10,
    },
    {
      'imageUrl': 'https://starkle.in/cdn/shop/articles/0u442694dafac94e6ea42f44e244b69bcf.jpg?v=1723528748&width=2048',
      'name': 'Starkle Collar',
      'price': '\$6,800',
      'color': 0xFF6B4E1A,
    },
    {
      'imageUrl': 'https://attrangi.in/cdn/shop/files/mortaara-super-big-indian-earrings-attrangi-1.jpg?v=1739814528',
      'name': 'Grand Jhumka',
      'price': '\$1,850',
      'color': 0xFF7A5000,
    },
    {
      'imageUrl': 'https://www.carlington.in/cdn/shop/files/Carlington_elite_analog_ladies_watch_CT_2007_rosewhite.jpg?v=1696689585&width=2400',
      'name': 'Elite Watch',
      'price': '\$3,200',
      'color': 0xFF6B3A2A,
    },
    {
      'imageUrl': 'https://www.amama.in/cdn/shop/files/BPB001-1_5744c75c-005a-47f2-881f-873af808d204.jpg?v=1756288008&width=2048',
      'name': 'Amama Bangle',
      'price': '\$1,450',
      'color': 0xFF5C3A00,
    },
    {
      'imageUrl': 'https://zerakijewels.com/cdn/shop/files/MKR04738.jpg?v=1739451847&width=1080',
      'name': 'Chandbali',
      'price': '\$2,650',
      'color': 0xFF5A3A00,
    },
  ];

  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();

    _allProducts = await _repository.getProducts();
    _applyFilterAndShuffle();

    isLoading = false;
    notifyListeners();
  }

  void selectCategory(int index) {
    if (selectedCategoryIndex == index) return;
    selectedCategoryIndex = index;
    _applyFilterAndShuffle();
    notifyListeners();
  }

  void toggleFavorite(String productId) {
    final index = _allProducts.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _allProducts[index].isFavorite = !_allProducts[index].isFavorite;
      
      // Update filtered list as well if it's there
      final filteredIndex = filteredProducts.indexWhere((p) => p.id == productId);
      if (filteredIndex != -1) {
        filteredProducts[filteredIndex].isFavorite = _allProducts[index].isFavorite;
      }
      
      notifyListeners();
    }
  }

  void _applyFilterAndShuffle() {
    if (selectedCategoryIndex == 0) {
      filteredProducts = List<Product>.from(_allProducts);
    } else {
      final category = categories[selectedCategoryIndex];
      filteredProducts = _allProducts.where((p) => p.category == category).toList();
    }
    filteredProducts.shuffle();
  }
}
