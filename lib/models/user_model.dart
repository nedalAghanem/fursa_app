class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String avatar;
  final String bio;
  final String nationality;
  final String countryOfResidence;
  final String countryOfGraduation;
  final int educationLevelId;
  final String educationLevel;
  final String workExperience;
  final int workFieldId;
  final String workField;
  final String gender;
  final String dateOfBirth;
  final String createdAt;
  final String updatedAt;
  final bool isEmailVerified;
  final bool isPhoneVerified;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '',
    this.avatar = '',
    this.bio = '',
    this.nationality = '',
    this.countryOfResidence = '',
    this.countryOfGraduation = '',
    this.educationLevelId = 0,
    this.educationLevel = '',
    this.workExperience = '',
    this.workFieldId = 0,
    this.workField = '',
    this.gender = '',
    this.dateOfBirth = '',
    this.createdAt = '',
    this.updatedAt = '',
    this.isEmailVerified = false,
    this.isPhoneVerified = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      avatar: json['avatar'] ?? '',
      bio: json['bio'] ?? '',
      nationality: json['nationality'] ?? '',
      countryOfResidence: json['country_of_residence'] ?? '',
      countryOfGraduation: json['country_of_graduation'] ?? '',
      educationLevelId: json['education_level_id'] ?? 0,
      educationLevel: json['education_level'] ?? '',
      workExperience: json['work_experience'] ?? '',
      workFieldId: json['work_field_id'] ?? 0,
      workField: json['work_field'] ?? '',
      gender: json['gender'] ?? '',
      dateOfBirth: json['date_of_birth'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      isEmailVerified: json['is_email_verified'] ?? false,
      isPhoneVerified: json['is_phone_verified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'bio': bio,
      'nationality': nationality,
      'country_of_residence': countryOfResidence,
      'country_of_graduation': countryOfGraduation,
      'education_level_id': educationLevelId,
      'education_level': educationLevel,
      'work_experience': workExperience,
      'work_field_id': workFieldId,
      'work_field': workField,
      'gender': gender,
      'date_of_birth': dateOfBirth,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'is_email_verified': isEmailVerified,
      'is_phone_verified': isPhoneVerified,
    };
  }

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? avatar,
    String? bio,
    String? nationality,
    String? countryOfResidence,
    String? countryOfGraduation,
    int? educationLevelId,
    String? educationLevel,
    String? workExperience,
    int? workFieldId,
    String? workField,
    String? gender,
    String? dateOfBirth,
    String? createdAt,
    String? updatedAt,
    bool? isEmailVerified,
    bool? isPhoneVerified,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      nationality: nationality ?? this.nationality,
      countryOfResidence: countryOfResidence ?? this.countryOfResidence,
      countryOfGraduation: countryOfGraduation ?? this.countryOfGraduation,
      educationLevelId: educationLevelId ?? this.educationLevelId,
      educationLevel: educationLevel ?? this.educationLevel,
      workExperience: workExperience ?? this.workExperience,
      workFieldId: workFieldId ?? this.workFieldId,
      workField: workField ?? this.workField,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
    );
  }

  // Helper methods
  String get initials {
    if (name.isEmpty) return '';
    final names = name.split(' ');
    if (names.length == 1) return names[0][0].toUpperCase();
    return '${names[0][0]}${names[1][0]}'.toUpperCase();
  }

  bool get hasAvatar {
    return avatar.isNotEmpty && avatar != 'null';
  }

  String get displayAvatar {
    return hasAvatar ? avatar : '';
  }

  bool get isProfileComplete {
    return name.isNotEmpty &&
        email.isNotEmpty &&
        nationality.isNotEmpty &&
        countryOfResidence.isNotEmpty &&
        educationLevelId > 0 &&
        workFieldId > 0;
  }

  int get age {
    if (dateOfBirth.isEmpty) return 0;
    try {
      final birth = DateTime.parse(dateOfBirth);
      final now = DateTime.now();
      return now.year - birth.year;
    } catch (e) {
      return 0;
    }
  }
}