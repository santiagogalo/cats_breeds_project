import 'package:cats_breeds_project/model/cat_breed.dart';
import 'package:cats_breeds_project/service/cat_service.dart';
import 'package:flutter/foundation.dart';

class CatBreedProvider extends ChangeNotifier {
  final CatApiService _apiService;

  List<CatBreed> _allBreeds = [];
  List<CatBreed> filteredBreeds = [];
  bool isLoading = false;
  String? errorMessage;

  CatBreedProvider({required CatApiService apiService})
    : _apiService = apiService;

  Future<void> loadBreeds() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      _allBreeds = await _apiService.fetchBreeds();
      filteredBreeds = _allBreeds;
    } catch (e) {
      errorMessage =
          "The cats couldn't be loaded. Please check your connection.";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void searchBreeds(String query) {
    if (query.trim().isEmpty) {
      filteredBreeds = _allBreeds;
    } else {
      final lowerCaseQuery = query.toLowerCase();
      filteredBreeds = _allBreeds.where((breed) {
        return breed.name.toLowerCase().contains(lowerCaseQuery);
      }).toList();
    }
    notifyListeners();
  }
}
