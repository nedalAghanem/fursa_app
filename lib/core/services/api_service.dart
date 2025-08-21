// lib/core/services/api_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'auth_service.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final AuthService _authService = AuthService();

  // Get headers with authentication
  Future<Map<String, String>> _getHeaders({bool includeAuth = true}) async {
    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    if (includeAuth) {
      final token = await _authService.getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  // Generic GET request
  Future<Map<String, dynamic>> get(String endpoint, {bool includeAuth = true}) async {
    try {
      final headers = await _getHeaders(includeAuth: includeAuth);
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
        headers: headers,
      );

      return _handleResponse(response);
    } catch (e) {
      throw ApiException('Network error: $e');
    }
  }

  // Generic POST request
  Future<Map<String, dynamic>> post(
      String endpoint, {
        Map<String, dynamic>? body,
        bool includeAuth = true,
      }) async {
    try {
      final headers = await _getHeaders(includeAuth: includeAuth);
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
        headers: headers,
        body: body != null ? jsonEncode(body) : null,
      );

      return _handleResponse(response);
    } catch (e) {
      throw ApiException('Network error: $e');
    }
  }

  // POST with form data
  Future<Map<String, dynamic>> postFormData(
      String endpoint,
      Map<String, String> fields, {
        List<http.MultipartFile>? files,
        bool includeAuth = true,
      }) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
      );

      // Add headers
      if (includeAuth) {
        final token = await _authService.getToken();
        if (token != null) {
          request.headers['Authorization'] = 'Bearer $token';
        }
      }
      request.headers['Accept'] = 'application/json';

      // Add fields
      request.fields.addAll(fields);

      // Add files
      if (files != null) {
        request.files.addAll(files);
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response);
    } catch (e) {
      throw ApiException('Network error: $e');
    }
  }

  // Handle API response
  Map<String, dynamic> _handleResponse(http.Response response) {
    final Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    } else {
      final message = data['message'] ?? 'Unknown error occurred';
      throw ApiException(message, statusCode: response.statusCode);
    }
  }

  // Job-related API calls
  Future<Map<String, dynamic>> getAllJobs({
    String? fromDate,
    String? toDate,
    String? countryOfGraduation,
    String? countryOfResidence,
    String? workFieldId,
    String? title,
    String? workPlace,
    String? genderPreference,
    String? educationLevelId,
    String? workExperience,
    String? businessManId,
  }) async {
    Map<String, String> queryParams = {};

    if (fromDate != null) queryParams['from_date'] = fromDate;
    if (toDate != null) queryParams['to_date'] = toDate;
    if (countryOfGraduation != null) queryParams['country_of_graduation'] = countryOfGraduation;
    if (countryOfResidence != null) queryParams['country_of_residence'] = countryOfResidence;
    if (workFieldId != null) queryParams['work_field_id'] = workFieldId;
    if (title != null) queryParams['title'] = title;
    if (workPlace != null) queryParams['work_place'] = workPlace;
    if (genderPreference != null) queryParams['gender_perfrence'] = genderPreference;
    if (educationLevelId != null) queryParams['education_level_id'] = educationLevelId;
    if (workExperience != null) queryParams['work_experience'] = workExperience;
    if (businessManId != null) queryParams['business_man_id'] = businessManId;

    return await postFormData(ApiConstants.allJobs, queryParams);
  }

  Future<Map<String, dynamic>> getJobDetails(int jobId) async {
    return await get('${ApiConstants.jobDetails}/$jobId');
  }

  Future<Map<String, dynamic>> markJobFavorite(int jobId) async {
    return await post('${ApiConstants.markFavorite}/$jobId/mark-favorite');
  }

  Future<Map<String, dynamic>> getFavoriteJobs() async {
    return await get(ApiConstants.favoriteJobs);
  }

  Future<Map<String, dynamic>> applyForJob(int jobId, {File? videoFile}) async {
    List<http.MultipartFile> files = [];

    if (videoFile != null) {
      files.add(await http.MultipartFile.fromPath('vedio', videoFile.path));
    }

    return await postFormData(
      '${ApiConstants.applyJob}/$jobId',
      {},
      files: files,
    );
  }

  Future<Map<String, dynamic>> getAllCompanies() async {
    return await get(ApiConstants.allCompanies, includeAuth: false);
  }

  Future<Map<String, dynamic>> getFAQs() async {
    return await get(ApiConstants.faqs, includeAuth: false);
  }

  Future<Map<String, dynamic>> getPolicies() async {
    return await get(ApiConstants.policies, includeAuth: false);
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException: $message';
}