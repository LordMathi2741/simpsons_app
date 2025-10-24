class EpisodeDto {
  int? id;
  String? airdate;
  int? episodeNumber;
  String? imagePath;
  String? name;
  int? season;
  String? synopsis;

  EpisodeDto(
      {this.id,
        this.airdate,
        this.episodeNumber,
        this.imagePath,
        this.name,
        this.season,
        this.synopsis});

  EpisodeDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    airdate = json['airdate'];
    episodeNumber = json['episode_number'];
    imagePath = json['image_path'];
    name = json['name'];
    season = json['season'];
    synopsis = json['synopsis'];
  }

}