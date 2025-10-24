class LocationDto {
  int? id;
  String? name;
  String? imagePath;
  String? town;
  String? use;

  LocationDto({this.id, this.name, this.imagePath, this.town, this.use});

  LocationDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    imagePath = json['image_path'];
    town = json['town'];
    use = json['use'];
  }

}