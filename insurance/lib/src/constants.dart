/// App constants for hardcoded strings and values
class AppConstants {
  // ===== Welcome & Main Menu Messages =====
  static const String welcomeMessage = '=== Welcome to InsureFlow - Insurance Management System ===';
  static const String mainMenuTitle = '--- MAIN MENU ---';
  static const String menuOption1 = '1. View Active Policies';
  static const String menuOption2 = '2. File a New Claim';
  static const String menuOption3 = '3. View Claims';
  static const String menuOption4 = '4. View Pending Tasks';
  static const String menuOption5 = '5. Exit';
  static const String menuPrompt = 'Please select an option (1-5): ';

  // ===== Policy Messages =====
  static const String policiesTitle = '--- Active Insurance Policies ---';
  static const String policiesSeparator = '--------------------------------------------';
  static const String noPoliciesMessage = '(No active policies found)';

  // ===== Claims Messages =====
  static const String claimsTitle = '--- Insurance Claims ---';
  static const String claimsSeparator = '--------------------------------------------';
  static const String noClaimsMessage = '(No claims filed)';
  static const String enterPolicyIdPrompt = 'Enter the Policy ID to file a claim: ';
  static const String enterClaimAmountPrompt = 'Enter the claim amount (\$): ';
  static const String enterClaimDescriptionPrompt = 'Enter claim description: ';

  // ===== Tasks Messages =====
  static const String tasksTitle = '--- Pending Insurance Tasks ---';
  static const String tasksSeparator = '--------------------------------------------';
  static const String noTasksMessage = '(No pending tasks)';

  // ===== Success & Error Messages =====
  static const String policyCreatedSuccess = '--> [Success] Policy created with ID: {0}';
  static const String claimFiledSuccess = '--> [Success] Claim filed with ID: {0}';
  static const String taskCreatedSuccess = '--> [Success] Task created: {0}';
  static const String invalidPolicyIdError = '--> [Error] Invalid Policy ID. Please try again.';
  static const String invalidMenuChoiceError = '--> [Error] Invalid choice. Please enter a number between 1 and 5.';
  static const String sessionExitMessage = '\nThank you for using InsureFlow. Goodbye!';

  // ===== Default Policies =====
  static const int defaultAutoInsuranceId = 1;
  static const String defaultAutoInsuranceName = 'Comprehensive Auto Insurance';
  static const double defaultAutoInsurancePremium = 1200.00;
  static const int defaultAutoInsuranceCoverage = 100000;

  static const int defaultHealthInsuranceId = 2;
  static const String defaultHealthInsuranceName = 'Health Insurance Plan';
  static const double defaultHealthInsurancePremium = 600.00;
  static const int defaultHealthInsuranceCoverage = 500000;

  static const int defaultHomeInsuranceId = 3;
  static const String defaultHomeInsuranceName = 'Home Owner Insurance';
  static const double defaultHomeInsurancePremium = 1500.00;
  static const int defaultHomeInsuranceCoverage = 250000;

  static const int defaultLifeInsuranceId = 4;
  static const String defaultLifeInsuranceName = 'Life Insurance Policy';
  static const double defaultLifeInsurancePremium = 50.00;
  static const int defaultLifeInsuranceCoverage = 1000000;

  // ===== Claim Status Constants =====
  static const String claimStatusPending = 'Pending';
  static const String claimStatusApproved = 'Approved';
  static const String claimStatusRejected = 'Rejected';
  static const String claimStatusProcessing = 'Processing';

  // ===== Task Priority Constants =====
  static const String taskPriorityHigh = 'High';
  static const String taskPriorityMedium = 'Medium';
  static const String taskPriorityLow = 'Low';
}
