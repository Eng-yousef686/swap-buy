class User {
  int? id;
  String? username;
  String? name;
  String? phone;
  String? email;
  String? gender;
  var profileImage;

  User({
    this.id,
    this.username,
    this.name,
    this.phone,
    this.email,
    this.gender,
    this.profileImage,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    gender = json['gender'];
    profileImage = json['profile_image'];
  }
}
