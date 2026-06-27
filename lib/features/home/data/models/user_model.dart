class UserModel {
  final String name;
  final int age;
  final String city;
  final String country;
  final String image;

  UserModel({
    required this.name,
    required this.age,
    required this.city,
    required this.country,
    required this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name:
      "${json["name"]["first"]} ${json["name"]["last"]}",
      age: json["dob"]["age"],
      city: json["location"]["city"],
      country: json["location"]["country"],
      image: json["picture"]["large"],
    );
  }
}