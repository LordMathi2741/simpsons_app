import 'package:flutter/cupertino.dart';

import '../../domain/episode.dto.dart';
import '../../infrastructure/episode.service.dart';

class EpisodeProvider extends ChangeNotifier {
  bool isLoading = false;
  bool everythingLoaded = false;
  int currentPage = 1;
  List<EpisodeDto> episodes = [];

  Future<void> loadPage() async {
    if (isLoading || everythingLoaded) return;

    isLoading = true;
    notifyListeners();

    final service = EpisodeService("episodes?page=$currentPage");
    await Future.delayed(const Duration(seconds: 2));
    final response = await service.get();
    final results = response["results"] as List<dynamic>;
    final newItems = List<EpisodeDto>.from(results.map((e) => EpisodeDto.fromJson(e)));

    episodes.addAll(newItems);
    if (newItems.isEmpty) everythingLoaded = true;
    currentPage++;
    isLoading = false;
    notifyListeners();
  }
}
