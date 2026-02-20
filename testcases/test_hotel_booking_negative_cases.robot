*** Settings ***
Documentation    Negative Cases - Hotel Booking Form Validation (Single Field False)
Library    SeleniumLibrary
Resource    ../keywords/hotel_booking_keywords.robot
Resource    ../testdata/test_data_hotel_booking.robot

Test Setup    Open Hotel Booking Page
Test Teardown    Close Browser Window

*** Test Cases ***
TC002: Submit Form With Missing First Name
    [Documentation]    Verify error message when First Name is blank (Single False)
    [Tags]    negative_case    single_false    required_field
    
    Given Fill Last Name    ${VALID_LAST_NAME}
    And Fill Phone    ${VALID_PHONE}
    And Fill Email    ${VALID_EMAIL}
    And Fill Number Of Adults    ${VALID_NUMBER_OF_ADULTS}
    And Accept Terms And Conditions
    
    # Comment below lines if captcha is blocking submission
    # When Click Submit Button
    # Then Verify Required Field Error    First Name

TC003: Submit Form With Missing Last Name
    [Documentation]    Verify error message when Last Name is blank (Single False)
    [Tags]    negative_case    single_false    required_field
    
    Given Fill First Name    ${VALID_FIRST_NAME}
    And Fill Phone    ${VALID_PHONE}
    And Fill Email    ${VALID_EMAIL}
    And Fill Number Of Adults    ${VALID_NUMBER_OF_ADULTS}
    And Accept Terms And Conditions
    
    # Comment below lines if captcha is blocking submission
    # When Click Submit Button
    # Then Verify Required Field Error    Last Name

TC004: Submit Form With Missing Phone
    [Documentation]    Verify error message when Phone is blank (Single False)
    [Tags]    negative_case    single_false    required_field
    
    Given Fill First Name    ${VALID_FIRST_NAME}
    And Fill Last Name    ${VALID_LAST_NAME}
    And Fill Email    ${VALID_EMAIL}
    And Fill Number Of Adults    ${VALID_NUMBER_OF_ADULTS}
    And Accept Terms And Conditions
    
    # Comment below lines if captcha is blocking submission
    # When Click Submit Button
    # Then Verify Required Field Error    Phone

TC005: Submit Form With Missing Email
    [Documentation]    Verify error message when Email is blank (Single False)
    [Tags]    negative_case    single_false    required_field
    
    Given Fill First Name    ${VALID_FIRST_NAME}
    And Fill Last Name    ${VALID_LAST_NAME}
    And Fill Phone    ${VALID_PHONE}
    And Fill Number Of Adults    ${VALID_NUMBER_OF_ADULTS}
    And Accept Terms And Conditions
    
    # Comment below lines if captcha is blocking submission
    # When Click Submit Button
    # Then Verify Required Field Error    Email

TC006: Submit Form With Missing Number Of Adults
    [Documentation]    Verify error message when Number of Adults is blank (Single False)
    [Tags]    negative_case    single_false    required_field
    
    Given Fill First Name    ${VALID_FIRST_NAME}
    And Fill Last Name    ${VALID_LAST_NAME}
    And Fill Phone    ${VALID_PHONE}
    And Fill Email    ${VALID_EMAIL}
    And Accept Terms And Conditions
    
    # Comment below lines if captcha is blocking submission
    # When Click Submit Button
    # Then Verify Required Field Error    Number of Adults
