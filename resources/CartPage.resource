*** Settings ***
Library    Browser

*** Keywords ***
Checkout
    Click    id=checkout
    Wait For Elements State    id=first-name    visible    timeout=5s
