class CharacterDto {
  int? id;
  int? age;
  String? birthdate;
  String? gender;
  String? name;
  String? occupation;
  String? portraitPath;
  List<String>? phrases;
  String? status;

  CharacterDto(
      {this.id,
        this.age,
        this.birthdate,
        this.gender,
        this.name,
        this.occupation,
        this.portraitPath,
        this.phrases,
        this.status});

  CharacterDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    age = json['age'];
    birthdate = json['birthdate'];
    gender = json['gender'];
    name = json['name'];
    occupation = json['occupation'];
    portraitPath = json['portrait_path'];
    phrases = json['phrases'].cast<String>();
    status = json['status'];
  }
}