class UserProfile {
  final String id;
  final String name;
  final int age;
  final String bio;
  final String imagePath;
  final String? location;
  final List<String>? interests;

  UserProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.bio,
    required this.imagePath,
    this.location,
    this.interests,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    int? age,
    String? bio,
    String? imagePath,
    String? location,
    List<String>? interests,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      bio: bio ?? this.bio,
      imagePath: imagePath ?? this.imagePath,
      location: location ?? this.location,
      interests: interests ?? this.interests,
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      age: json['age'] as int,
      bio: json['bio'] as String,
      imagePath: json['imagePath'] as String,
      location: json['location'] as String?,
      interests: json['interests'] != null
          ? List<String>.from(json['interests'] as List)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'bio': bio,
      'imagePath': imagePath,
      'location': location,
      'interests': interests,
    };
  }

  @override
  String toString() {
    return 'UserProfile(id: $id, name: $name, age: $age, bio: $bio, imagePath: $imagePath)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserProfile && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
