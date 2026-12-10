import 'package:insurance/src/constants.dart';

/// Represents an Insurance Policy
class Policy {
  final int id;
  final String name;
  final double annualPremium;
  final int coverageAmount;
  final String status; // active, inactive, cancelled
  final DateTime startDate;

  Policy({
    required this.id,
    required this.name,
    required this.annualPremium,
    required this.coverageAmount,
    required this.status,
    required this.startDate,
  });

  @override
  String toString() =>
      'Policy #$id: $name | Premium: \$$annualPremium/year | Coverage: \$$coverageAmount | Status: $status';
}

/// Represents an Insurance Claim
class Claim {
  final int id;
  final int policyId;
  final double claimAmount;
  final String description;
  final String status; // Pending, Approved, Rejected, Processing
  final DateTime filedDate;

  Claim({
    required this.id,
    required this.policyId,
    required this.claimAmount,
    required this.description,
    required this.status,
    required this.filedDate,
  });

  @override
  String toString() =>
      'Claim #$id | Policy #$policyId | Amount: \$$claimAmount | Status: $description | Filed: ${filedDate.toString().split(' ')[0]}';
}

/// Represents a Task in the insurance workflow
class Task {
  final int id;
  final String title;
  final String description;
  final String priority; // High, Medium, Low
  final String status; // pending, in-progress, completed
  final DateTime dueDate;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.dueDate,
  });

  @override
  String toString() =>
      'Task #$id: $title | Priority: $priority | Status: $status | Due: ${dueDate.toString().split(' ')[0]}';
}

/// Finds a policy by ID in the policy list
///
/// [policies] The list of available policies
/// [policyId] The ID of the policy to find
/// Returns the Policy if found, null otherwise
Policy? findPolicyById(List<Policy> policies, int policyId) {
  try {
    return policies.firstWhere((p) => p.id == policyId);
  } catch (e) {
    return null;
  }
}

/// Validates user input as a valid policy ID
///
/// [input] The user input to parse
/// [policiesList] The list of available policies
/// Returns the parsed policy ID if valid, null otherwise
int? validatePolicyId(String? input, List<Policy> policiesList) {
  int? chosenId = int.tryParse(input ?? '');
  if (chosenId != null && policiesList.any((p) => p.id == chosenId)) {
    return chosenId;
  }
  return null;
}

/// Parses a double from user input
///
/// [input] The user input to parse
/// Returns the parsed double if valid, null otherwise
double? parseAmount(String? input) {
  return double.tryParse(input ?? '');
}

/// Calculates the policy renewal date (1 year from start)
///
/// [policy] The insurance policy
/// Returns the renewal date
DateTime calculateRenewalDate(Policy policy) {
  return policy.startDate.add(Duration(days: 365));
}

/// Determines claim eligibility based on policy status and coverage
///
/// [policy] The insurance policy
/// [claimAmount] The amount being claimed
/// Returns true if claim can be filed, false otherwise
bool isClaimEligible(Policy policy, double claimAmount) {
  return policy.status == 'active' && claimAmount > 0 && claimAmount <= policy.coverageAmount;
}

/// Generates a summary of pending claims for a specific policy
///
/// [claims] The list of all claims
/// [policyId] The policy ID to filter by
/// Returns a list of claims for the given policy
List<Claim> getPolicyClaimsHistory(List<Claim> claims, int policyId) {
  return claims.where((c) => c.policyId == policyId).toList();
}

/// Calculates total claimed amount for a policy
///
/// [claims] The list of all claims
/// [policyId] The policy ID to filter by
/// Returns the sum of all claim amounts for the policy
double calculateTotalClaimsByPolicy(List<Claim> claims, int policyId) {
  double total = 0.0;
  for (var claim in claims) {
    if (claim.policyId == policyId && claim.status == AppConstants.claimStatusApproved) {
      total += claim.claimAmount;
    }
  }
  return total;
}
