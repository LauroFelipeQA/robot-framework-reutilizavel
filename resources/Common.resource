*** Settings ***
Library    Browser
Library    OperatingSystem
Library    BuiltIn
Library    String

*** Keywords ***
Handle Test Teardown
    [Documentation]    If the test failed, take a screenshot and save it under results/browser/screenshot/. Always close the browser.
    ${status}=    Get Variable Value    ${TEST STATUS}
    Run Keyword If    '${status}' == 'FAIL'    Capture Failure
    Close All Browsers

Capture Failure
    [Documentation]    Create screenshots directory, sanitize test name and take screenshot.
    ${test_name}=    Get Variable Value    ${TEST NAME}
    ${safe_name}=    Replace String    ${test_name}    ${SPACE}    _
    ${dir}=    Set Variable    results/browser/screenshot
    ${exists}=    Run Keyword And Return Status    Directory Should Exist    ${dir}
    Run Keyword If    not ${exists}    Create Directory    ${dir}
    ${path}=    Set Variable    ${dir}/${safe_name}.png
    Run Keyword And Ignore Error    Take Screenshot    ${path}


Close All Browsers
    Run Keyword And Ignore Error    Close Browser    ALL

