*** Settings ***
Library    Browser

*** Keywords ***
Open Login Page
    New Browser    chromium    headless=False
    New Page       https://www.saucedemo.com
    Wait For Elements State    id=user-name    visible    timeout=10s

Login As Standard User
    [Arguments]    ${username}=standard_user    ${password}=secret_sauce
    Fill Text    id=user-name    ${username}
    Fill Text    id=password     ${password}
    Click        id=login-button
    Wait For Elements State    [data-test="inventory-container"]    visible    timeout=10s
