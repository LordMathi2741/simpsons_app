import 'package:flutter/cupertino.dart';

import '../../domain/location.dto.dart';
import '../../infrastructure/location.service.dart';

class LocationProvider extends ChangeNotifier {
  bool isLoading = false;
  bool everythingLoaded = false;
  int currentPage = 1;
  List<LocationDto> locations = [];

  Future<void> loadPage() async {
    if (isLoading || everythingLoaded) return;

    isLoading = true;
    notifyListeners();

    final service = LocationService("locations?page=$currentPage");
    await Future.delayed(const Duration(seconds: 2));
    final response = await service.get();
    final results = response["results"] as List<dynamic>;
    final newItems = List<LocationDto>.from(results.map((e) => LocationDto.fromJson(e)));

    locations.addAll(newItems);
    if (newItems.isEmpty) everythingLoaded = true;
    currentPage++;
    isLoading = false;
    notifyListeners();
  }
}
