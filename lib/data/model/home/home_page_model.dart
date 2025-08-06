import 'package:flutter/material.dart';

import '../../../core/client.dart';

class HomePageViewModel extends ChangeNotifier {
  HomePageViewModel() {
    getCuisines();
  }

  String? error;
  bool isLoading = true;
  List cuisines = [];

  Future<void> getCuisines() async {
    isLoading = true;
    notifyListeners();
    var response = await request.get("cuisines/list");
    if (response.statusCode != 200) {
      isLoading = false;
      error = response.data;
      notifyListeners();
      throw Exception(response.data);
    } else {
      isLoading = false;
      cuisines = response.data;
      notifyListeners();
    }
  }

}