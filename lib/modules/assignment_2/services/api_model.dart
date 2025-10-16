import 'package:hive/hive.dart';
part 'api_model.g.dart'; // make sure this line exists!

@HiveType(typeId: 0)
class Users {
  @HiveField(0)
  int? id;

  @HiveField(1)
  String? email;

  @HiveField(2)
  String? password;

  @HiveField(3)
  String? name;

  @HiveField(4)
  String? role;

  @HiveField(5)
  String? avatar;

  @HiveField(6)
  String? creationAt;

  @HiveField(7)
  String? updatedAt;

  Users({
    this.id,
    this.email,
    this.password,
    this.name,
    this.role,
    this.avatar,
    this.creationAt,
    this.updatedAt,
  });

  factory Users.fromJson(Map<String, dynamic> json) => Users(
        id: json['id'] as int?,
        email: json['email'] as String?,
        password: null,
        name: json['name']  as String?,
        role: json['role']  as String?,
        avatar: json['avatar']  as String?,
        creationAt: null,
        updatedAt: null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'password': password,
        'name': name,
        'role': role,
        'avatar': avatar,
        'creationAt': creationAt,
        'updatedAt': updatedAt,
      };
}
