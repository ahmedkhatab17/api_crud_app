class User {
  String id;
  String name;
  String age;
  String email;

  User({required this.id, required this.name, required this.age, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'] ,name: json['name'], age: json['age'], email: json['email']);
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'age': age, 'email': email};
  }
}
