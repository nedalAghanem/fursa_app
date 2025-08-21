// lib/providers/job_provider.dart
import 'package:flutter/foundation.dart';
import '../core/services/api_service.dart';
import '../models/job_model.dart';
import '../models/company_model.dart';

class JobProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  // Jobs data
  List<Job> _jobs = [];
  List<Job> _favoriteJobs = [];
  List<Company> _companies = [];
  Job? _selectedJob;

  // Loading states
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _isFavoritesLoading = false;

  // Error handling
  String? _error;

  // Pagination
  int _currentPage = 1;
  bool _hasMoreData = true;

  // Filter parameters
  JobFilter _currentFilter = JobFilter();

  // Getters
  List<Job> get jobs => _jobs;
  List<Job> get favoriteJobs => _favoriteJobs;
  List<Company> get companies => _companies;
  Job? get selectedJob => _selectedJob;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get isFavoritesLoading => _isFavoritesLoading;
  String? get error => _error;
  bool get hasMoreData => _hasMoreData;
  JobFilter get currentFilter => _currentFilter;

  // Fetch all jobs with filters
  Future<void> fetchJobs({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasMoreData = true;
      _jobs.clear();
    }

    if (!_hasMoreData) return;

    if (_currentPage == 1) {
      _isLoading = true;
    } else {
      _isLoadingMore = true;
    }
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getAllJobs(
        page: _currentPage,
        filter: _currentFilter,
      );

      if (response['success'] == true) {
        final List<dynamic> jobsData = response['data']['jobs'] ?? [];
        final List<Job> newJobs = jobsData.map((json) => Job.fromJson(json)).toList();

        if (refresh) {
          _jobs = newJobs;
        } else {
          _jobs.addAll(newJobs);
        }

        // Check if there's more data
        _hasMoreData = newJobs.isNotEmpty;
        if (_hasMoreData) {
          _currentPage++;
        }
      } else {
        _error = response['message'] ?? 'Failed to fetch jobs';
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      debugPrint('Fetch jobs error: $e');
    } finally {
      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  // Fetch job details
  Future<void> fetchJobDetails(int jobId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getJobDetails(jobId);

      if (response['success'] == true) {
        _selectedJob = Job.fromJson(response['data']);
      } else {
        _error = response['message'] ?? 'Failed to fetch job details';
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      debugPrint('Fetch job details error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch favorite jobs
  Future<void> fetchFavoriteJobs() async {
    _isFavoritesLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getFavoriteJobs();

      if (response['success'] == true) {
        final List<dynamic> jobsData = response['data'] ?? [];
        _favoriteJobs = jobsData.map((json) => Job.fromJson(json)).toList();
      } else {
        _error = response['message'] ?? 'Failed to fetch favorite jobs';
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      debugPrint('Fetch favorite jobs error: $e');
    } finally {
      _isFavoritesLoading = false;
      notifyListeners();
    }
  }

  // Toggle favorite job
  Future<bool> toggleFavorite(int jobId) async {
    try {
      final response = await _apiService.markJobFavorite(jobId);

      if (response['success'] == true) {
        // Update the job's favorite status in the main list
        final jobIndex = _jobs.indexWhere((job) => job.id == jobId);
        if (jobIndex != -1) {
          _jobs[jobIndex] = _jobs[jobIndex].copyWith(
            isFavorite: !_jobs[jobIndex].isFavorite,
          );
        }

        // Update selected job if it's the same
        if (_selectedJob?.id == jobId) {
          _selectedJob = _selectedJob?.copyWith(
            isFavorite: !_selectedJob!.isFavorite,
          );
        }

        // Refresh favorites list
        fetchFavoriteJobs();

        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to update favorite';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      notifyListeners();
      debugPrint('Toggle favorite error: $e');
      return false;
    }
  }

  // Apply for job
  Future<bool> applyForJob(int jobId, {String? videoPath}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.applyForJob(jobId, videoPath: videoPath);

      if (response['success'] == true) {
        // Update the job's applied status
        final jobIndex = _jobs.indexWhere((job) => job.id == jobId);
        if (jobIndex != -1) {
          _jobs[jobIndex] = _jobs[jobIndex].copyWith(hasApplied: true);
        }

        // Update selected job if it's the same
        if (_selectedJob?.id == jobId) {
          _selectedJob = _selectedJob?.copyWith(hasApplied: true);
        }

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to apply for job';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Network error. Please check your connection.';
      _isLoading = false;
      notifyListeners();
      debugPrint('Apply for job error: $e');
      return false;
    }
  }

  // Fetch companies for filter
  Future<void> fetchCompanies() async {
    try {
      final response = await _apiService.getAllCompanies();

      if (response['success'] == true) {
        final List<dynamic> companiesData = response['data'] ?? [];
        _companies = companiesData.map((json) => Company.fromJson(json)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Fetch companies error: $e');
    }
  }

  // Apply filters
  void applyFilter(JobFilter filter) {
    _currentFilter = filter;
    fetchJobs(refresh: true);
  }

  // Clear filters
  void clearFilters() {
    _currentFilter = JobFilter();
    fetchJobs(refresh: true);
  }

  // Search jobs
  void searchJobs(String query) {
    _currentFilter = _currentFilter.copyWith(title: query);
    fetchJobs(refresh: true);
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Clear selected job
  void clearSelectedJob() {
    _selectedJob = null;
    notifyListeners();
  }

  // Get job by ID from current list
  Job? getJobById(int jobId) {
    try {
      return _jobs.firstWhere((job) => job.id == jobId);
    } catch (e) {
      return null;
    }
  }

  // Check if job is favorite
  bool isJobFavorite(int jobId) {
    return _favoriteJobs.any((job) => job.id == jobId);
  }

  // Remove job from favorites locally
  void removeFromFavorites(int jobId) {
    _favoriteJobs.removeWhere((job) => job.id == jobId);

    // Update main jobs list
    final jobIndex = _jobs.indexWhere((job) => job.id == jobId);
    if (jobIndex != -1) {
      _jobs[jobIndex] = _jobs[jobIndex].copyWith(isFavorite: false);
    }

    notifyListeners();
  }
}

// Job filter model
class JobFilter {
  final String? fromDate;
  final String? toDate;
  final int? countryOfGraduation;
  final int? countryOfResidence;
  final int? workFieldId;
  final String? title;
  final String? workPlace;
  final String? genderPreference;
  final int? educationLevelId;
  final int? workExperience;
  final int? businessManId;

  JobFilter({
    this.fromDate,
    this.toDate,
    this.countryOfGraduation,
    this.countryOfResidence,
    this.workFieldId,
    this.title,
    this.workPlace,
    this.genderPreference,
    this.educationLevelId,
    this.workExperience,
    this.businessManId,
  });

  JobFilter copyWith({
    String? fromDate,
    String? toDate,
    int? countryOfGraduation,
    int? countryOfResidence,
    int? workFieldId,
    String? title,
    String? workPlace,
    String? genderPreference,
    int? educationLevelId,
    int? workExperience,
    int? businessManId,
  }) {
    return JobFilter(
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      countryOfGraduation: countryOfGraduation ?? this.countryOfGraduation,
      countryOfResidence: countryOfResidence ?? this.countryOfResidence,
      workFieldId: workFieldId ?? this.workFieldId,
      title: title ?? this.title,
      workPlace: workPlace ?? this.workPlace,
      genderPreference: genderPreference ?? this.genderPreference,
      educationLevelId: educationLevelId ?? this.educationLevelId,
      workExperience: workExperience ?? this.workExperience,
      businessManId: businessManId ?? this.businessManId,
    );
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> data = {};

    if (fromDate != null) data['from_date'] = fromDate;
    if (toDate != null) data['to_date'] = toDate;
    if (countryOfGraduation != null) data['country_of_graduation'] = countryOfGraduation.toString();
    if (countryOfResidence != null) data['country_of_residence'] = countryOfResidence.toString();
    if (workFieldId != null) data['work_field_id'] = workFieldId.toString();
    if (title != null) data['title'] = title;
    if (workPlace != null) data['work_place'] = workPlace;
    if (genderPreference != null) data['gender_perfrence'] = genderPreference;
    if (educationLevelId != null) data['education_level_id'] = educationLevelId.toString();
    if (workExperience != null) data['work_experience'] = workExperience.toString();
    if (businessManId != null) data['business_man_id'] = businessManId.toString();

    return data;
  }
}