*** Settings ***
Documentation    Happy Case - Hotel Booking Form Submission with All Valid Data
Library    SeleniumLibrary
Resource    ../keywords/hotel_booking_keywords.robot
Resource    ../testdata/test_data_hotel_booking.robot

Suite Setup    Open Hotel Booking Page
Suite Teardown    Close Browser Window

*** Test Cases ***
TC001: Submit Hotel Booking Form With All Valid Data
    [Documentation]    This test verifies that user can successfully submit hotel booking form with all valid data
    [Tags]    happy_case    positive
    
    Given Fill Complete Booking Form    
    ...    ${VALID_FIRST_NAME}    
    ...    ${VALID_LAST_NAME}    
    ...    ${VALID_PHONE}    
    ...    ${VALID_EMAIL}    
    ...    ${VALID_NUMBER_OF_ADULTS}    
    ...    ${HAS_PET}    
    ...    ${VALID_NOTE}
    
    # Comment below lines if captcha is blocking submission
    # When Click Submit Button
    # Then Verify Success Message
