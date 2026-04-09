class LoginData {
  // --- Step 1 Data ---
  String fullName = '';
  String email = '';
  String phoneNumber = '';
  String password = '';

  // --- Step 2 Data (These are the missing setters!) ---
  String businessName = '';
  String informalName = '';
  String address = '';
  String city = '';
  String state = '';
  int zipCode = 0;

  // --- Step 3 Data ---
  String registrationProofPath = '';

  // --- Step 4 Data ---
  // This matches the format the API expects
  Map<String, List<String>> businessHours = {
    "mon": [], "tue": [], "wed": [], "thu": [], "fri": [], "sat": [], "sun": []
  };
}