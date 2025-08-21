class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Name validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }

    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }

    if (value.length > 50) {
      return 'Name must be less than 50 characters';
    }

    return null;
  }

  // Phone validation
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    final phoneRegex = RegExp(r'^\+?[1-9]\d{1,14}$');
    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[\s\-\(\)]'), ''))) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  // Required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Bio validation
  static String? validateBio(String? value) {
    if (value != null && value.length > 500) {
      return 'Bio must be less than 500 characters';
    }
    return null;
  }

  // File validation for video uploads
  static String? validateVideoFile(String? filePath) {
    if (filePath == null || filePath.isEmpty) {
      return 'Video file is required';
    }

    final allowedExtensions = ['.mp4', '.avi', '.mov', '.wmv', '.flv'];
    final extension = filePath.toLowerCase().substring(filePath.lastIndexOf('.'));

    if (!allowedExtensions.contains(extension)) {
      return 'Only video files (mp4, avi, mov, wmv, flv) are allowed';
    }

    return null;
  }

  // Date validation
  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Date is required';
    }

    try {
      DateTime.parse(value);
      return null;
    } catch (e) {
      return 'Please enter a valid date';
    }
  }

  // Age validation (for date of birth)
  static String? validateAge(String? dateOfBirth, {int minAge = 16, int maxAge = 100}) {
    if (dateOfBirth == null || dateOfBirth.isEmpty) {
      return 'Date of birth is required';
    }

    try {
      final birth = DateTime.parse(dateOfBirth);
      final now = DateTime.now();
      final age = now.year - birth.year;

      if (birth.isAfter(now.subtract(Duration(days: age * 365)))) {
        // Adjust if birthday hasn't occurred this year
        return 'You must be at least $minAge years old';
      }

      if (age < minAge) {
        return 'You must be at least $minAge years old';
      }

      if (age > maxAge) {
        return 'Please enter a valid date of birth';
      }

      return null;
    } catch (e) {
      return 'Please enter a valid date of birth';
    }
  }

  // Salary range validation
  static String? validateSalaryRange(String? minSalary, String? maxSalary) {
    if (minSalary != null && maxSalary != null &&
        minSalary.isNotEmpty && maxSalary.isNotEmpty) {
      try {
        final min = double.parse(minSalary);
        final max = double.parse(maxSalary);

        if (min > max) {
          return 'Minimum salary cannot be greater than maximum salary';
        }

        if (min < 0 || max < 0) {
          return 'Salary must be a positive number';
        }
      } catch (e) {
        return 'Please enter valid salary amounts';
      }
    }
    return null;
  }

  // URL validation
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return null; // URL is optional
    }

    try {
      final uri = Uri.parse(value);
      if (!uri.hasScheme || (uri.scheme != 'http' && uri.scheme != 'https')) {
        return 'Please enter a valid URL (http:// or https://)';
      }
      return null;
    } catch (e) {
      return 'Please enter a valid URL';
    }
  }

  // Work experience validation
  static String? validateWorkExperience(String? value) {
    if (value == null || value.isEmpty) {
      return 'Work experience is required';
    }

    try {
      final years = int.parse(value);
      if (years < 0) {
        return 'Work experience must be 0 or greater';
      }
      if (years > 50) {
        return 'Please enter a valid work experience';
      }
      return null;
    } catch (e) {
      return 'Please enter a valid number of years';
    }
  }
}