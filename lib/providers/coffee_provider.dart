import 'package:flutter/material.dart';
import 'package:translator/translator.dart';
import '../models/coffee.dart';
import '../services/api_service.dart';

class CoffeeProvider extends ChangeNotifier {
  List<Coffee> _coffees = [];
  List<Coffee> get coffees => _coffees;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  final _translator = GoogleTranslator();
  final Map<int, String> _translatedDescriptions = {};

  CoffeeProvider() {
    // Data fetching is now initiated from the HomeScreen.
  }

  Future<void> fetchCoffees() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners(); // Notify UI to show loading indicator

    try {
      _coffees = await ApiService.getHotCoffees();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String> translateDescription(Coffee coffee) async {
    if (_translatedDescriptions.containsKey(coffee.id)) {
      return _translatedDescriptions[coffee.id]!;
    }

    try {
      final translation = await _translator.translate(
        coffee.description,
        from: 'auto',
        to: 'en',
      );
      final translatedText = translation.text;
      _translatedDescriptions[coffee.id] = translatedText;
      return translatedText;
    } catch (e) {
      return 'Error translating description.';
    }
  }

  bool hasTranslatedDescription(int coffeeId) {
    return _translatedDescriptions.containsKey(coffeeId);
  }
}
