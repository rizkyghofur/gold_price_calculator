import 'package:flutter/material.dart';
import '../core/models/gold_price.dart';
import '../data/repositories/gold_repository.dart';

class GoldProvider extends ChangeNotifier {
  final GoldRepository repository;

  GoldProvider({required this.repository});

  GoldPrice? _goldPrice;
  GoldPrice? get goldPrice => _goldPrice;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  int _selectedKarat = 24;
  int get selectedKarat => _selectedKarat;

  double _weight = 0.0;
  double get weight => _weight;

  double _totalPrice = 0.0;
  double get totalPrice => _totalPrice;

  Future<void> fetchGoldPrice() async {
    _isLoading = true;
    _error = null;
    _totalPrice = 0.0;
    _weight = 0.0;
    _selectedKarat = 24;
    notifyListeners();

    try {
      _goldPrice = await repository.getGoldPrice();
      _calculate();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateKarat(int karat) {
    _selectedKarat = karat;
    _calculate();
    notifyListeners();
  }

  void updateWeight(double weight) {
    _weight = weight;
    _calculate();
    notifyListeners();
  }

  void _calculate() {
    if (_goldPrice != null) {
      // Logic moved directly into provider for simplicity
      if (_weight < 0) {
        _totalPrice = 0;
      } else {
        _totalPrice = _goldPrice!.basePrice * (_selectedKarat / 24) * _weight;
      }
    }
  }
}
