class AppConstants {
  // App Information
  static const String appName = 'SecureBank';
  static const String appVersion = '1.0.0';
  
  // API Configuration
  static const String baseUrl = 'https://api.securebank.com';
  static const String apiVersion = 'v1';
  
  // Storage Keys
  static const String userBoxKey = 'user_box';
  static const String accountBoxKey = 'account_box';
  static const String transactionBoxKey = 'transaction_box';
  static const String settingsBoxKey = 'settings_box';
  
  // Shared Preferences Keys
  static const String isLoggedInKey = 'is_logged_in';
  static const String userIdKey = 'user_id';
  static const String biometricEnabledKey = 'biometric_enabled';
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  
  // Security
  static const int pinLength = 6;
  static const int maxLoginAttempts = 3;
  static const int sessionTimeoutMinutes = 15;
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Transaction Limits
  static const double maxTransferAmount = 10000.0;
  static const double maxDailyTransferLimit = 25000.0;
  static const double maxWithdrawalAmount = 5000.0;
  
  // Currencies
  static const List<String> supportedCurrencies = ['USD', 'EUR', 'GBP', 'CAD'];
  static const String defaultCurrency = 'USD';
  
  // Date Formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'MMM dd, yyyy HH:mm';
  
  // Error Messages
  static const String networkError = 'Network connection error. Please try again.';
  static const String genericError = 'Something went wrong. Please try again.';
  static const String authenticationError = 'Authentication failed. Please login again.';
  static const String insufficientFunds = 'Insufficient funds for this transaction.';
  static const String invalidAmount = 'Please enter a valid amount.';
  
  // Success Messages
  static const String transactionSuccess = 'Transaction completed successfully!';
  static const String transferSuccess = 'Transfer completed successfully!';
  static const String loginSuccess = 'Welcome back!';
  
  // Validation
  static const String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phonePattern = r'^\+?[1-9]\d{1,14}$';
  
  // Feature Flags
  static const bool enableBiometrics = true;
  static const bool enableNotifications = true;
  static const bool enableDarkMode = true;
  static const bool enableTransferLimits = true;
}

class AppColors {
  // Primary Colors
  static const int primaryBlue = 0xFF1E3A8A;
  static const int primaryGreen = 0xFF059669;
  static const int primaryRed = 0xFFDC2626;
  static const int primaryOrange = 0xFFEA580C;
  
  // Neutral Colors
  static const int white = 0xFFFFFFFF;
  static const int black = 0xFF000000;
  static const int gray50 = 0xFFF9FAFB;
  static const int gray100 = 0xFFF3F4F6;
  static const int gray200 = 0xFFE5E7EB;
  static const int gray300 = 0xFFD1D5DB;
  static const int gray400 = 0xFF9CA3AF;
  static const int gray500 = 0xFF6B7280;
  static const int gray600 = 0xFF4B5563;
  static const int gray700 = 0xFF374151;
  static const int gray800 = 0xFF1F2937;
  static const int gray900 = 0xFF111827;
  
  // Status Colors
  static const int success = 0xFF10B981;
  static const int warning = 0xFFF59E0B;
  static const int error = 0xFFEF4444;
  static const int info = 0xFF3B82F6;
}

class AppIcons {
  // Navigation Icons
  static const String home = 'home';
  static const String accounts = 'account_balance';
  static const String transactions = 'receipt_long';
  static const String transfer = 'swap_horiz';
  static const String profile = 'person';
  
  // Action Icons
  static const String send = 'send';
  static const String receive = 'call_received';
  static const String pay = 'payment';
  static const String deposit = 'add_circle';
  static const String withdraw = 'remove_circle';
  
  // Security Icons
  static const String fingerprint = 'fingerprint';
  static const String faceId = 'face';
  static const String lock = 'lock';
  static const String unlock = 'lock_open';
  
  // UI Icons
  static const String search = 'search';
  static const String filter = 'filter_list';
  static const String sort = 'sort';
  static const String menu = 'menu';
  static const String close = 'close';
  static const String back = 'arrow_back';
  static const String forward = 'arrow_forward';
  static const String up = 'keyboard_arrow_up';
  static const String down = 'keyboard_arrow_down';
}