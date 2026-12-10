# InsureFlow - Insurance Management System
<img width="494" height="330" alt="image" src="https://github.com/user-attachments/assets/ff78e650-a5fe-475e-8641-5f3c52244f74" />

A command-line insurance management application built with Dart. This application demonstrates interactive CLI development, collection management, policy/claim handling, and test-driven development practices for the insurance domain.

## Project Focus

InsureFlow provides a complete insurance management solution with:
- **Policy Management**: View and manage active insurance policies (Auto, Health, Home, Life)
- **Claims Processing**: File new insurance claims, track claim status and history
- **Task Management**: View pending insurance workflow tasks by priority
- **Policy Analytics**: Calculate renewal dates, track approved claims by policy, validate claim eligibility
- **Command-line Interface**: User-friendly interactive menu for insurance operations

## Features

### Policies
- View active insurance policies with coverage details
- Track policy premiums and coverage amounts
- Calculate policy renewal dates (annual)
- Validate claim eligibility based on policy status and coverage limits

### Claims
- File new insurance claims with validation
- Track claim amount, status (Pending, Approved, Rejected, Processing)
- View complete claim history by policy
- Calculate total approved claims per policy

### Tasks
- View pending insurance workflow tasks
- Track task priority (High, Medium, Low)
- Filter tasks by status
- Manage task due dates

## How to Run the Project Locally

### 1. Get Dependencies
First, fetch all project dependencies:

```bash
dart pub get
```

### 2. Run the Application
Execute the main application with:

```bash
dart run bin/main.dart
```

Or alternatively:

```bash
dart run
```

The application will start an interactive command-line menu where you can:
- View active insurance policies
- File new claims against policies
- Track claim status and history
- Manage pending tasks
- Exit the application

## How to Launch Tests Locally

### Run All Tests
Execute the complete test suite:

```bash
dart test
```

### Run Tests with Verbose Output
For detailed test execution information:

```bash
dart test -v
```

### Run Specific Test File
To run only a specific test file:

```bash
dart test test/insurance_test.dart
```

## Project Structure

```
insurance/
├── bin/
│   └── main.dart           # Application entry point
├── lib/
│   └── src/
│       ├── constants.dart  # Application constants
│       ├── internal.dart   # Core business logic and models
├── test/
│   └── insurance_test.dart # Unit tests
├── pubspec.yaml            # Project dependencies and configuration
├── analysis_options.yaml   # Dart analysis rules
└── README.md               # This file
```

## Dependencies

- **lints**: ^6.0.0 - Dart linting rules for code quality
- **test**: ^1.25.6 - Testing framework for Dart

