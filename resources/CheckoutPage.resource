*** Settings ***
Library    Browser

*** Keywords ***
Fill Checkout Info
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Fill Text    id=first-name    ${first_name}
    Fill Text    id=last-name     ${last_name}
    Fill Text    id=postal-code   ${postal_code}
    Click        id=continue
    Wait For Elements State    id=checkout_summary_container    visible    timeout=5s
