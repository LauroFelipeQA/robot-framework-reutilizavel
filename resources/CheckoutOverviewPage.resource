*** Settings ***
Library    Browser

*** Keywords ***
Finish Order
    Click    id=finish
    Wait For Elements State    id=back-to-products    visible    timeout=5s
