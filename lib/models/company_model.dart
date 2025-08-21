import 'package:fursa_app/models/job_model.dart';

class CompanyModel {
  final int id;
  final String name;
  final String logo;
  final String description;
  final String typeOfBusiness;
  final int numberOfEmployees;
  final String country;
  final String website;
  final String email;
  final String phone;
  final String address;
  final String establishedYear;
  final List<JobModel> recentJobs;

  CompanyModel({
    required this.id,
    required this.name,
    required this.logo,
    required this.description,
    required this.typeOfBusiness,
    required this.numberOfEmployees,
    required this.country,
    this.website = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.establishedYear = '',
    this.recentJobs = const [],
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      logo: json['logo'] ?? '',
      description: json['description'] ?? '',
      typeOfBusiness: json['type_of_business'] ?? '',
      numberOfEmployees: json['number_of_employees'] ?? 0,
      country: json['country'] ?? '',
      website: json['website'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      establishedYear: json['established_year'] ?? '',
      recentJobs: (json['recent_jobs'] as List<dynamic>?)
          ?.map((job) => JobModel.fromJson(job))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'description': description,
      'type_of_business': typeOfBusiness,
      'number_of_employees': numberOfEmployees,
      'country': country,
      'website': website,
      'email': email,
      'phone': phone,
      'address': address,
      'established_year': establishedYear,
      'recent_jobs': recentJobs.map((job) => job.toJson()).toList(),
    };
  }

  CompanyModel copyWith({
    int? id,
    String? name,
    String? logo,
    String? description,
    String? typeOfBusiness,
    int? numberOfEmployees,
    String? country,
    String? website,
    String? email,
    String? phone,
    String? address,
    String? establishedYear,
    List<JobModel>? recentJobs,
  }) {
    return CompanyModel(
      id: id ?? this.id,
      name: name ?? this.name,
      logo: logo ?? this.logo,
      description: description ?? this.description,
      typeOfBusiness: typeOfBusiness ?? this.typeOfBusiness,
      numberOfEmployees: numberOfEmployees ?? this.numberOfEmployees,
      country: country ?? this.country,
      website: website ?? this.website,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      establishedYear: establishedYear ?? this.establishedYear,
      recentJobs: recentJobs ?? this.recentJobs,
    );
  }

  // Helper methods
  String get formattedEmployeeCount {
    if (numberOfEmployees == 0) return 'Not specified';
    if (numberOfEmployees < 50) return '1-49 employees';
    if (numberOfEmployees < 200) return '50-199 employees';
    if (numberOfEmployees < 1000) return '200-999 employees';
    return '1000+ employees';
  }

  bool get hasLogo {
    return logo.isNotEmpty && logo != 'null';
  }

  String get displayLogo {
    return hasLogo ? logo : '';
  }
}