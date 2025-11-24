*** Settings ***
Library    Browser

*** Keywords ***
Back To Products
    Click    id=back-to-products
    Wait For Elements State    [data-test="inventory-container"]    visible    timeout=5s
