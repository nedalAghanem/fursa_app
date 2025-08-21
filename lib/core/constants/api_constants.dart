class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://fursaty.kicklance.com';
  static const String apiVersion = '/ar/api';
  static const String fullBaseUrl = '$baseUrl$apiVersion';

  // Authentication endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';

  // Job endpoints
  static const String allJobs = '/job-seeker/all-jobs';
  static const String jobDetails = '/job-seeker/job-details';
  static const String markFavorite = '/job-seeker/jobs';
  static const String favoriteJobs = '/job-seeker/favorite-jobs';
  static const String applyJob = '/job-seeker/jobs/applied';

  // General endpoints
  static const String allCompanies = '/all-companies';
  static const String faqs = '/faqs';
  static const String policies = '/policies';

  // Headers
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static Map<String, String> getAuthHeaders(String token) {
    return {
      ...headers,
      'Authorization': 'Bearer $token',
    };
  }

  // Default token for testing (from Postman collection)
  static const String defaultToken = '146|NmNVeKL3hmU9GJGrSf3rzFYDlUAGSM3FOIrJc3pr';
}
