*** Settings ***
Resource    ../resources/LoginPage.resource
Resource    ../resources/ProductsPage.resource
Resource    ../resources/CartPage.resource
Resource    ../resources/CheckoutPage.resource
Resource    ../resources/CheckoutOverviewPage.resource
Resource    ../resources/CheckoutCompletePage.resource
Resource    ../resources/Common.resource
Test Teardown    Handle Test Teardown

*** Test Cases ***
Compra Completa no SauceDemo
    [Documentation]    Cenário de login com credenciais corretas e compra completa de um produto.
    Open Login Page
    Login As Standard User
    Select Product    item_4_title_link
    Add Product To Cart
    Go To Cart
    Checkout
    Fill Checkout Info    TesteRobot    Playwright    88888-888
    Finish Order
    Back To Products

Login Falho - Credenciais Inválidas
    [Documentation]    Cenário que tenta logar com credenciais incorretas.
    Open Login Page
    Fill Text    id=user-name    invalid_user
    Fill Text    id=password     wrong_pass
    Click        id=login-button
    Wait For Elements State    css=.error-message-container    visible    timeout=5s
    ${err}=    Get Text    css=.error-message-container
    Should Contain    ${err}    Epic sadface

Login Falho - Forçar Falha (teste de captura)
    [Documentation]    Teste intencionalmente falho para validar que o teardown captura screenshot quando o teste falha.
    Open Login Page
    Fill Text    id=user-name    invalid_user
    Fill Text    id=password     wrong_pass
    Click        id=login-button
    Wait For Elements State    css=.error-message-container    visible    timeout=5s
    ${err2}=   Get Text    css=.error-message-container
    # Asserção propositalmente incorreta — irá falhar e disparar o teardown que captura screenshot
    Should Contain    ${err2}    TEXT_THAT_DOES_NOT_EXIST_TO_FORCE_FAILURE
