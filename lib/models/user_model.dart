
enum SortOption {
  az,
  za,
  recentlyUpdated,
  recentlyAdded,
}

class User{
  final int id;
  final String name;
  final String email;
  final String username;
  final String phone;
  final String role;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? birthday;
  final String avatarUrl;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
    required this.phone,
    this.role = 'Friend',
    required this.createdAt,
    required this.updatedAt,
    this.birthday,
    required this.avatarUrl
  });

  factory User.fromJson(Map<String, dynamic> json){
    final name = json.containsKey('firstName') 
    ? '${json['firstName']} ${json['lastName']}'
    : json['name'];
    return User(
      id: json['id'],
      name: name, 
      email: json['email'],
      username: json['username'],
      phone: json['phone'],
      role: json['role'] ?? 'Friend',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      birthday: json['birthday'] != null? DateTime.parse(json['birthday']) : null,
      avatarUrl: json['avatarUrl'],
    );
  }
   Map<String, dynamic> toJson(){
    return{
      'id': id,
      'name': name,
      'email': email,
      'username': username,
      'phone': phone,
      'role': role,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'birthday': birthday?.toIso8601String(),
      'avatarUrl': avatarUrl,
   };
   }

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? username,
    String? phone,
    String? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? birthday,
    String? avatarUrl,
  }){
    return User(
      id: id ?? this.id,
      name: name?? this.name,
      email: email ?? this.email,
      username: username ?? this.username,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      birthday: birthday ?? this.birthday,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      );
  }
}