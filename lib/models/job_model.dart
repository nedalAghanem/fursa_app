class JobModel {
  final int id;
  final String title;
  final String companyName;
  final String companyLocation;
  final String description;
  final String salary;
  final String experience;
  final String category;
  final String timeAgo;
  final String timeRemaining;
  final String views;
  final String expiryDays;
  final List<String> skills;
  final String workField;
  final String countryOfEmployment;
  final String requiredExperience;
  final String jobType;
  final String workPlace;
  final String genderPreference;
  final String educationLevel;
  final List<String> candidateRequirements;
  final String businessManId;
  final bool isFavorite;
  final bool isApplied;

  JobModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.companyLocation,
    required this.description,
    required this.salary,
    required this.experience,
    required this.category,
    required this.timeAgo,
    required this.timeRemaining,
    required this.views,
    required this.expiryDays,
    required this.skills,
    required this.workField,
    required this.countryOfEmployment,
    required this.requiredExperience,
    required this.jobType,
    required this.workPlace,
    required this.genderPreference,
    required this.educationLevel,
    required this.candidateRequirements,
    required this.businessManId,
    this.isFavorite = false,
    this.isApplied = false,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      companyName: json['company_name'] ?? '',
      companyLocation: json['company_location'] ?? '',
      description: json['description'] ?? '',
      salary: json['salary'] ?? '',
      experience: json['experience'] ?? '',
      category: json['category'] ?? '',
      timeAgo: json['time_ago'] ?? '',
      timeRemaining: json['time_remaining'] ?? '',
      views: json['views'] ?? '0',
      expiryDays: json['expiry_days'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      workField: json['work_field'] ?? '',
      countryOfEmployment: json['country_of_employment'] ?? '',
      requiredExperience: json['required_experience'] ?? '',
      jobType: json['job_type'] ?? '',
      workPlace: json['work_place'] ?? '',
      genderPreference: json['gender_preference'] ?? '',
      educationLevel: json['education_level'] ?? '',
      candidateRequirements: List<String>.from(json['candidate_requirements'] ?? []),
      businessManId: json['business_man_id'] ?? '',
      isFavorite: json['is_favorite'] ?? false,
      isApplied: json['is_applied'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'company_name': companyName,
      'company_location': companyLocation,
      'description': description,
      'salary': salary,
      'experience': experience,
      'category': category,
      'time_ago': timeAgo,
      'time_remaining': timeRemaining,
      'views': views,
      'expiry_days': expiryDays,
      'skills': skills,
      'work_field': workField,
      'country_of_employment': countryOfEmployment,
      'required_experience': requiredExperience,
      'job_type': jobType,
      'work_place': workPlace,
      'gender_preference': genderPreference,
      'education_level': educationLevel,
      'candidate_requirements': candidateRequirements,
      'business_man_id': businessManId,
      'is_favorite': isFavorite,
      'is_applied': isApplied,
    };
  }

  JobModel copyWith({
    int? id,
    String? title,
    String? companyName,
    String? companyLocation,
    String? description,
    String? salary,
    String? experience,
    String? category,
    String? timeAgo,
    String? timeRemaining,
    String? views,
    String? expiryDays,
    List<String>? skills,
    String? workField,
    String? countryOfEmployment,
    String? requiredExperience,
    String? jobType,
    String? workPlace,
    String? genderPreference,
    String? educationLevel,
    List<String>? candidateRequirements,
    String? businessManId,
    bool? isFavorite,
    bool? isApplied,
  }) {
    return JobModel(
      id: id ?? this.id,
      title: title ?? this.title,
      companyName: companyName ?? this.companyName,
      companyLocation: companyLocation ?? this.companyLocation,
      description: description ?? this.description,
      salary: salary ?? this.salary,
      experience: experience ?? this.experience,
      category: category ?? this.category,
      timeAgo: timeAgo ?? this.timeAgo,
      timeRemaining: timeRemaining ?? this.timeRemaining,
      views: views ?? this.views,
      expiryDays: expiryDays ?? this.expiryDays,
      skills: skills ?? this.skills,
      workField: workField ?? this.workField,
      countryOfEmployment: countryOfEmployment ?? this.countryOfEmployment,
      requiredExperience: requiredExperience ?? this.requiredExperience,
      jobType: jobType ?? this.jobType,
      workPlace: workPlace ?? this.workPlace,
      genderPreference: genderPreference ?? this.genderPreference,
      educationLevel: educationLevel ?? this.educationLevel,
      candidateRequirements: candidateRequirements ?? this.candidateRequirements,
      businessManId: businessManId ?? this.businessManId,
      isFavorite: isFavorite ?? this.isFavorite,
      isApplied: isApplied ?? this.isApplied,
    );
  }

  // Static method to create sample data for demo
  static List<JobModel> getSampleJobs() {
    return [
      JobModel(
        id: 1,
        title: 'Web and Mobile Development',
        companyName: 'PURE for IT Solutions',
        companyLocation: 'Kuwait',
        description: 'Lorem Ipsum dolor sit amet, consectetur adipiscing elit, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo',
        salary: '100\$ - 250\$',
        experience: '3 Years',
        category: 'Engineering',
        timeAgo: '30 min',
        timeRemaining: '3 days rem.',
        views: '21 K',
        expiryDays: '14 days',
        skills: ['Java', 'Java Script', 'Bootstrap', 'PHP Development'],
        workField: 'Information Technology',
        countryOfEmployment: 'Kuwait',
        requiredExperience: '2 - 5 Years',
        jobType: 'Full-time',
        workPlace: 'Office',
        genderPreference: 'All',
        educationLevel: 'Bachelor',
        candidateRequirements: ['Kuwait, Palestinian, Indian'],
        businessManId: '1',
      ),
      JobModel(
        id: 2,
        title: 'Web and Mobile Development',
        companyName: 'PURE for IT Solutions',
        companyLocation: 'Kuwait',
        description: 'Lorem Ipsum dolor sit amet, consectetur adipiscing elit, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua.',
        salary: '100\$ - 250\$',
        experience: '3 Years',
        category: 'Engineering',
        timeAgo: '30 min',
        timeRemaining: '3 days rem.',
        views: '21 K',
        expiryDays: '14 days',
        skills: ['Java', 'Java Script', 'Bootstrap'],
        workField: 'Information Technology',
        countryOfEmployment: 'Kuwait',
        requiredExperience: '2 - 5 Years',
        jobType: 'Full-time',
        workPlace: 'Office',
        genderPreference: 'All',
        educationLevel: 'Bachelor',
        candidateRequirements: ['Kuwait, Palestinian, Indian'],
        businessManId: '1',
      ),
    ];
  }
}