## 1.0.0

### Major Transformation: Shop to Insurance Management System

#### New Features
- **Insurance Policy Management**: View and manage multiple active policies (Auto, Health, Home, Life)
- **Claims Processing System**: File, track, and manage insurance claims with validation
- **Task Management**: Organize and track pending insurance workflow tasks by priority
- **Policy Analytics**: Calculate renewal dates, track claims history, validate claim eligibility

#### Core Classes
- `Policy`: Represents an insurance policy with coverage details and status
- `Claim`: Handles insurance claims with filing date, amount, status tracking, and policy linkage
- `Task`: Manages workflow tasks with priority levels and due dates

#### Key Functions
- `findPolicyById()`: Locate policies by ID
- `validatePolicyId()`: Validate policy IDs from user input
- `isClaimEligible()`: Verify claim eligibility based on policy status and coverage
- `getPolicyClaimsHistory()`: Retrieve all claims associated with a specific policy
- `calculateTotalClaimsByPolicy()`: Sum approved claims for a policy
- `parseAmount()`: Parse monetary input values
- `calculateRenewalDate()`: Calculate annual policy renewal dates

#### Application Flow
- Interactive CLI menu with 5 main options
- Option 1: View active policies with coverage details
- Option 2: File new claims with validation checks
- Option 3: View all claims with status tracking
- Option 4: View pending insurance tasks filtered by priority
- Option 5: Exit application

#### Testing
- 15+ test cases covering Policy, Claim, and Task creation
- Unit tests for all utility functions
- Integration tests for complete workflows
- 100% test pass rate

#### Technical Details
- Transformed from e-commerce (shop) domain to insurance domain
- Updated all constants and messages for insurance terminology
- Maintained Dart best practices and documentation
- All code is properly typed and validated

