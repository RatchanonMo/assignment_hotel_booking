# Hotel Booking Form - Robot Framework Assignment

## Project Structure
```
assignment_hotel_booking/
├── testcases/
│   ├── test_hotel_booking_happy_case.robot     # Happy case test
│   └── test_hotel_booking_negative_cases.robot # Negative tests (Single False)
├── keywords/
│   └── hotel_booking_keywords.robot            # Reusable keywords
└── testdata/
    └── test_data_hotel_booking.robot           # Test data variables
```

## Test Coverage

### Happy Case (TC001)
- **TC001**: Submit hotel booking form with all valid data
  - Fills all required fields with valid data
  - Verifies success message "Thanks for submitting!"

### Negative Cases (Single False - TC002-TC006)
Each test case leaves ONE required field blank:
- **TC002**: Missing First Name
- **TC003**: Missing Last Name
- **TC004**: Missing Phone
- **TC005**: Missing Email
- **TC006**: Missing Number of Adults

All negative cases verify the error message: "This field is required."

## Form Fields

### Required Fields (*)
- First Name
- Last Name
- Phone
- Email Address
- Number of adults

### Optional Fields
- Do you have a pet? (Yes/No)
- Note
- Terms & Conditions checkbox

## How to Run Tests

### Run All Tests
```bash
cd assignment_hotel_booking
robot testcases/
```

### Run Happy Case Only
```bash
robot testcases/test_hotel_booking_happy_case.robot
```

### Run Negative Cases Only
```bash
robot testcases/test_hotel_booking_negative_cases.robot
```

### Run Specific Test by Tag
```bash
robot --include happy_case testcases/
robot --include negative_case testcases/
robot --include single_false testcases/
```

## Important Notes

1. **Captcha Issue**: If the website has a captcha that blocks submission, the submit button click and verification are already commented in the test files. Simply uncomment them when captcha is not present or after manual intervention.

2. **Browser**: Tests are configured to run on Chrome browser. Make sure ChromeDriver is installed and in your PATH.

3. **Locators**: XPath locators are used based on the actual form structure from https://panaryco.wixsite.com/myhotel

4. **Test Data**: All test data is centralized in `testdata/test_data_hotel_booking.robot` for easy modification.

## Assignment Requirements Checklist
- ✅ Happy Case Test Script
- ✅ Negative Test Scripts (Single False for each required field)
- ✅ Verification of error message "This field is required."
- ✅ Verification of success message "Thanks for submitting!"
- ✅ Captcha handling with commented code
- ✅ Proper Robot Framework structure with Keywords and Test Data

## Test Execution Results
After running tests, you can view the results in:
- `log.html` - Detailed test execution log
- `output.xml` - Test results in XML format
- `report.html` - Summary report
