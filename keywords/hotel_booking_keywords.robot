*** Settings ***
Library    SeleniumLibrary
Resource    ../testdata/test_data_hotel_booking.robot

*** Keywords ***
Open Hotel Booking Page
    Open Browser    ${HOTEL_URL}    chrome
    Maximize Browser Window

Close Browser Window
    Close All Browsers

Fill First Name
    [Arguments]    ${first_name}
    Input Text    xpath=//input[@name='first-name']    ${first_name}

Fill Last Name
    [Arguments]    ${last_name}
    Input Text    xpath=//input[@name='last-name']    ${last_name}

Fill Phone
    [Arguments]    ${phone}
    Input Text    xpath=//input[@name='phone']    ${phone}

Fill Email
    [Arguments]    ${email}
    Input Text    xpath=//input[@name='email']    ${email}

Fill Number Of Adults
    [Arguments]    ${number}
    Wait Until Element Is Visible    xpath=//*[contains(@id,'collection_comp')]    timeout=10s
    Sleep    1s    # Give the dropdown time to fully initialize
    # Click to open the dropdown
    Click Element    xpath=//*[contains(@id,'collection_comp')]
    Sleep    0.5s
    # Click the menu item with the specified value
    Execute JavaScript    document.querySelector('[id="menuitem-${number}"]').click();

Select Pet Option
    [Arguments]    ${option}
    # Use JavaScript to click the radio button (element is covered by other UI)
    Execute JavaScript    document.querySelector('input[type="radio"][value="${option}"]').click();

Fill Note
    [Arguments]    ${note}
    Input Text    xpath=//input[@name='note']    ${note}

Accept Terms And Conditions
    # Use JavaScript to click the checkbox (element is covered by other UI)
    Execute JavaScript    document.querySelector('input[type="checkbox"]').click();

Click Submit Button
    Click Button    xpath=//button[@aria-label='Submit']

Verify Success Message
    Wait Until Element Is Visible    xpath=//*[contains(text(),'Thanks for submitting!')]    timeout=10s
    Element Should Be Visible    xpath=//*[contains(text(),'Thanks for submitting!')]

Verify Required Field Error
    [Arguments]    ${field_label}
    ${error_visible}=    Run Keyword And Return Status    Element Should Be Visible    xpath=//*[contains(text(),'This field is required.')]
    Should Be True    ${error_visible}    Field ${field_label} should show required error message

Fill All Required Fields
    [Arguments]    ${first_name}    ${last_name}    ${phone}    ${email}    ${adults}
    Fill First Name    ${first_name}
    Fill Last Name    ${last_name}
    Fill Phone    ${phone}
    Fill Email    ${email}
    Fill Number Of Adults    ${adults}

Fill Complete Booking Form
    [Arguments]    ${first_name}    ${last_name}    ${phone}    ${email}    ${adults}    ${pet}    ${note}
    Fill First Name    ${first_name}
    Fill Last Name    ${last_name}
    Fill Phone    ${phone}
    Fill Email    ${email}
    Fill Number Of Adults    ${adults}
    Select Pet Option    ${pet}
    Fill Note    ${note}
    Accept Terms And Conditions
