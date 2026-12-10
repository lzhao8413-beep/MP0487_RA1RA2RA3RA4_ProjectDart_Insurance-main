import 'package:insurance/src/internal.dart';
import 'package:insurance/src/constants.dart';
import 'package:test/test.dart';

void main() {
  group('Insurance Domain Models', () {
    test('Policy should be created with correct properties', () {
      final policy = Policy(
        id: AppConstants.defaultAutoInsuranceId,
        name: AppConstants.defaultAutoInsuranceName,
        annualPremium: AppConstants.defaultAutoInsurancePremium,
        coverageAmount: AppConstants.defaultAutoInsuranceCoverage,
        status: 'active',
        startDate: DateTime(2023, 1, 15),
      );
      expect(policy.id, AppConstants.defaultAutoInsuranceId);
      expect(policy.name, AppConstants.defaultAutoInsuranceName);
      expect(policy.annualPremium, AppConstants.defaultAutoInsurancePremium);
      expect(policy.status, 'active');
    });

    test('Claim should be created with correct properties', () {
      final claim = Claim(
        id: 1001,
        policyId: 1,
        claimAmount: 5000.00,
        description: 'Vehicle collision damage',
        status: AppConstants.claimStatusApproved,
        filedDate: DateTime(2024, 8, 10),
      );
      expect(claim.id, 1001);
      expect(claim.policyId, 1);
      expect(claim.claimAmount, 5000.00);
      expect(claim.status, AppConstants.claimStatusApproved);
    });

    test('Task should be created with correct properties', () {
      final task = Task(
        id: 101,
        title: 'Review Claim #1002',
        description: 'Process health insurance claim',
        priority: AppConstants.taskPriorityHigh,
        status: 'pending',
        dueDate: DateTime(2024, 10, 12),
      );
      expect(task.id, 101);
      expect(task.title, 'Review Claim #1002');
      expect(task.priority, AppConstants.taskPriorityHigh);
      expect(task.status, 'pending');
    });
  });

  group('Policy Management Functions', () {
    test('findPolicyById should locate policies correctly', () {
      final policies = [
        Policy(
          id: AppConstants.defaultAutoInsuranceId,
          name: AppConstants.defaultAutoInsuranceName,
          annualPremium: AppConstants.defaultAutoInsurancePremium,
          coverageAmount: AppConstants.defaultAutoInsuranceCoverage,
          status: 'active',
          startDate: DateTime(2023, 1, 15),
        ),
        Policy(
          id: AppConstants.defaultHealthInsuranceId,
          name: AppConstants.defaultHealthInsuranceName,
          annualPremium: AppConstants.defaultHealthInsurancePremium,
          coverageAmount: AppConstants.defaultHealthInsuranceCoverage,
          status: 'active',
          startDate: DateTime(2022, 6, 10),
        ),
      ];
      expect(findPolicyById(policies, AppConstants.defaultAutoInsuranceId)?.name,
          AppConstants.defaultAutoInsuranceName);
      expect(findPolicyById(policies, AppConstants.defaultHealthInsuranceId)?.name,
          AppConstants.defaultHealthInsuranceName);
      expect(findPolicyById(policies, 999), isNull);
    });

    test('validatePolicyId should accept valid IDs and reject invalid ones', () {
      final policies = [
        Policy(
          id: 1,
          name: 'Auto Insurance',
          annualPremium: 1200.00,
          coverageAmount: 100000,
          status: 'active',
          startDate: DateTime(2023, 1, 15),
        ),
        Policy(
          id: 2,
          name: 'Health Insurance',
          annualPremium: 600.00,
          coverageAmount: 500000,
          status: 'active',
          startDate: DateTime(2022, 6, 10),
        ),
      ];
      expect(validatePolicyId('1', policies), 1);
      expect(validatePolicyId('2', policies), 2);
      expect(validatePolicyId('3', policies), isNull);
      expect(validatePolicyId('abc', policies), isNull);
      expect(validatePolicyId(null, policies), isNull);
    });

    test('calculateRenewalDate should add 1 year to start date', () {
      final policy = Policy(
        id: 1,
        name: 'Auto Insurance',
        annualPremium: 1200.00,
        coverageAmount: 100000,
        status: 'active',
        startDate: DateTime(2023, 1, 15),
      );
      final renewalDate = calculateRenewalDate(policy);
      expect(renewalDate, DateTime(2024, 1, 15));
    });
  });

  group('Claim Management Functions', () {
    test('isClaimEligible should validate active policies with valid amounts', () {
      final activePolicy = Policy(
        id: 1,
        name: 'Auto Insurance',
        annualPremium: 1200.00,
        coverageAmount: 100000,
        status: 'active',
        startDate: DateTime(2023, 1, 15),
      );
      final inactivePolicy = Policy(
        id: 2,
        name: 'Old Insurance',
        annualPremium: 1200.00,
        coverageAmount: 100000,
        status: 'inactive',
        startDate: DateTime(2020, 1, 15),
      );

      expect(isClaimEligible(activePolicy, 50000.00), true);
      expect(isClaimEligible(activePolicy, 0.00), false);
      expect(isClaimEligible(activePolicy, 150000.00), false);
      expect(isClaimEligible(inactivePolicy, 50000.00), false);
    });

    test('getPolicyClaimsHistory should filter claims by policy ID', () {
      final claims = [
        Claim(
          id: 1001,
          policyId: 1,
          claimAmount: 5000.00,
          description: 'Vehicle collision',
          status: AppConstants.claimStatusApproved,
          filedDate: DateTime(2024, 8, 10),
        ),
        Claim(
          id: 1002,
          policyId: 1,
          claimAmount: 2000.00,
          description: 'Minor damage',
          status: AppConstants.claimStatusPending,
          filedDate: DateTime(2024, 9, 15),
        ),
        Claim(
          id: 1003,
          policyId: 2,
          claimAmount: 3000.00,
          description: 'Health claim',
          status: AppConstants.claimStatusApproved,
          filedDate: DateTime(2024, 9, 20),
        ),
      ];

      final policy1Claims = getPolicyClaimsHistory(claims, 1);
      expect(policy1Claims.length, 2);
      expect(policy1Claims[0].policyId, 1);
      expect(policy1Claims[1].policyId, 1);

      final policy2Claims = getPolicyClaimsHistory(claims, 2);
      expect(policy2Claims.length, 1);
      expect(policy2Claims[0].id, 1003);
    });

    test('calculateTotalClaimsByPolicy should sum only approved claims', () {
      final claims = [
        Claim(
          id: 1001,
          policyId: 1,
          claimAmount: 5000.00,
          description: 'Vehicle collision',
          status: AppConstants.claimStatusApproved,
          filedDate: DateTime(2024, 8, 10),
        ),
        Claim(
          id: 1002,
          policyId: 1,
          claimAmount: 2000.00,
          description: 'Minor damage',
          status: AppConstants.claimStatusPending,
          filedDate: DateTime(2024, 9, 15),
        ),
        Claim(
          id: 1003,
          policyId: 1,
          claimAmount: 3000.00,
          description: 'Another claim',
          status: AppConstants.claimStatusApproved,
          filedDate: DateTime(2024, 9, 20),
        ),
      ];

      final total = calculateTotalClaimsByPolicy(claims, 1);
      expect(total, 8000.00); // 5000 + 3000 (rejected claim not counted)
    });

    test('parseAmount should parse valid double inputs', () {
      expect(parseAmount('100.00'), 100.00);
      expect(parseAmount('5000'), 5000.0);
      expect(parseAmount('123.45'), 123.45);
      expect(parseAmount('0'), 0.0);
      expect(parseAmount('abc'), isNull);
      expect(parseAmount(null), isNull);
    });
  });

  group('Integration Tests', () {
    test('should process complete claim workflow', () {
      final policies = [
        Policy(
          id: 1,
          name: 'Auto Insurance',
          annualPremium: 1200.00,
          coverageAmount: 100000,
          status: 'active',
          startDate: DateTime(2023, 1, 15),
        ),
      ];

      final claims = <Claim>[];
      
      // Verify policy exists
      final policy = findPolicyById(policies, 1);
      expect(policy, isNotNull);
      expect(policy!.status, 'active');

      // Verify claim eligibility
      expect(isClaimEligible(policy, 50000.00), true);

      // Add claim
      final newClaim = Claim(
        id: 1001,
        policyId: 1,
        claimAmount: 50000.00,
        description: 'Vehicle damage',
        status: AppConstants.claimStatusPending,
        filedDate: DateTime.now(),
      );
      claims.add(newClaim);

      // Verify claim was added
      expect(claims.length, 1);
      expect(getPolicyClaimsHistory(claims, 1).length, 1);
    });

    test('should handle multiple policies and claims', () {
      final policies = [
        Policy(
          id: 1,
          name: 'Auto Insurance',
          annualPremium: 1200.00,
          coverageAmount: 100000,
          status: 'active',
          startDate: DateTime(2023, 1, 15),
        ),
        Policy(
          id: 2,
          name: 'Health Insurance',
          annualPremium: 600.00,
          coverageAmount: 500000,
          status: 'active',
          startDate: DateTime(2022, 6, 10),
        ),
      ];

      final claims = [
        Claim(
          id: 1001,
          policyId: 1,
          claimAmount: 5000.00,
          description: 'Vehicle collision',
          status: AppConstants.claimStatusApproved,
          filedDate: DateTime(2024, 8, 10),
        ),
        Claim(
          id: 1002,
          policyId: 2,
          claimAmount: 2500.00,
          description: 'Emergency room visit',
          status: AppConstants.claimStatusApproved,
          filedDate: DateTime(2024, 9, 15),
        ),
      ];

      expect(policies.length, 2);
      expect(claims.length, 2);
      expect(calculateTotalClaimsByPolicy(claims, 1), 5000.00);
      expect(calculateTotalClaimsByPolicy(claims, 2), 2500.00);
    });
  });
}
