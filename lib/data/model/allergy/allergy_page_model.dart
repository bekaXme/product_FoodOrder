import 'package:flutter/material.dart';
import '../../../core/client.dart';


class AllergyPageViewModel extends ChangeNotifier {
  AllergyPageViewModel() {
    getAllergies();
  }

  String? error;
  bool isLoading = true;
  List allergies = [];

  Future<void> getAllergies() async {
    isLoading = true;
    notifyListeners();
    var response = await request.get("allergic/list");
    if (response.statusCode != 200) {
      isLoading = false;
      error = response.data;
      notifyListeners();
      throw Exception(response.data);
    } else {
      isLoading = false;
      allergies = response.data;
      notifyListeners();
    }
  }
}