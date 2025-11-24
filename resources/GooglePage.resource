*** Settings ***
Library    Browser

*** Keywords ***
Open Google
    New Browser    chromium    headless=False
    New Page       http://localhost:8000/testpage.html
    # Espera até o campo de busca estar visível (ajusta timeout conforme necessário)
    Wait For Elements State    input[name="q"]    visible    timeout=10s
    # Tentativa extra de fechar modais com botão de fechar geral
    Run Keyword And Ignore Error    Click    button[aria-label="Close"]
    Run Keyword And Ignore Error    Click    button[aria-label="Fechar"]
    # Aguarda novamente o campo de busca ficar pronto
    Wait For Elements State    input[name="q"]    visible    timeout=5s

Search For Text
    [Arguments]    ${text}
    Click          input[name="q"]
    Fill Text      input[name="q"]    ${text}
    Press Keys     input[name="q"]    Enter
