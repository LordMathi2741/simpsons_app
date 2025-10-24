import 'package:flutter/cupertino.dart';

import '../../domain/character.dto.dart';
import '../../infrastructure/character.service.dart';

class CharacterProvider extends ChangeNotifier {
  bool isLoading = false;
  bool everythingLoaded = false;
  int currentPage = 1;
  List<CharacterDto> characters = [];

  Future<void> loadPage() async {
    if (isLoading || everythingLoaded) return;

    isLoading = true;
    notifyListeners();

    final service = CharacterService("characters?page=$currentPage");
    await Future.delayed(const Duration(seconds: 2));
    final response = await service.get();
    final results = response["results"] as List<dynamic>;
    final newItems = List<CharacterDto>.from(results.map((e) => CharacterDto.fromJson(e)));

    characters.addAll(newItems);
    if (newItems.isEmpty) everythingLoaded = true;
    currentPage++;
    isLoading = false;
    notifyListeners();
  }
}
