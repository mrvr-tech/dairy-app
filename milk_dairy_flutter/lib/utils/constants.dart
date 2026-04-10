// App Constants
const String appName = 'Milk Dairy Pro';
const String appVersion = '1.0.0';

// API & Backend
String get supabaseUrl => 'YOUR_SUPABASE_URL';
String get supabaseAnonKey => 'YOUR_SUPABASE_ANON_KEY';

// Rate Calculation
const double baseFatRate = 50.0; // ₹ per litre for standard FAT
const double fatIncrement = 5.0; // ₹ per % increase in FAT
const double snfIncrement = 2.0; // ₹ per % increase in SNF

// Validation
const int minMobileLength = 10;
const int maxMobileLength = 10;
const int minNameLength = 3;
const int maxNameLength = 50;
const int maxAddressLength = 200;

// Pagination
const int pageSize = 20;

// Duration
const Duration apiTimeoutDuration = Duration(seconds: 30);
const Duration debounceTimeout = Duration(milliseconds: 500);

// Cache Duration
const Duration cacheDuration = Duration(minutes: 30);

// Messages
class AppMessages {
  static const String appTitle = 'Milk Dairy Pro';
  static const String loadingMessage = 'Loading...';
  static const String errorMessage = 'Something went wrong';
  static const String noDataMessage = 'No data available';
  static const String successMessage = 'Operation successful';
  static const String failedMessage = 'Operation failed';
  static const String confirmDelete = 'Are you sure you want to delete?';
  static const String enterMobile = 'Enter mobile number';
  static const String enterOTP = 'Enter OTP sent to your number';
  static const String enterName = 'Enter your name';
  static const String selectRole = 'Select your role';
  static const String enterAddress = 'Enter your address';
  static const String loginSuccess = 'Login successful';
  static const String logoutSuccess = 'Logged out successfully';
  static const String registerSuccess = 'Registered successfully';
  static const String updateSuccess = 'Updated successfully';
  static const String deleteSuccess = 'Deleted successfully';
  static const String invalidMobile = 'Invalid mobile number';
  static const String invalidOTP = 'Invalid OTP';
  static const String alreadyRegistered = 'Already registered';
  static const String tryAgain = 'Try again';
  static const String retry = 'Retry';
  static const String back = 'Back';
  static const String ok = 'OK';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String view = 'View';
  static const String logout = 'Logout';
}

// Route Names
class RouteNames {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String farmerDashboard = '/farmer/dashboard';
  static const String customerDashboard = '/customer/dashboard';
  static const String adminDashboard = '/admin/dashboard';
  static const String addMilkEntry = '/farmer/add-milk';
  static const String milkHistory = '/farmer/history';
  static const String payments = '/payments';
  static const String orders = '/customer/orders';
  static const String profile = '/profile';
}

// Status Strings
class StatusStrings {
  static const String pending = 'Pending';
  static const String confirmed = 'Confirmed';
  static const String delivered = 'Delivered';
  static const String cancelled = 'Cancelled';
  static const String active = 'Active';
  static const String paused = 'Paused';
  static const String credit = 'Credit';
  static const String debit = 'Debit';
}

// Currency
const String currencySymbol = '₹';
const String currencyCode = 'INR';
