# robot-framework-reutilizavel
Criei essa documentação para quando precisar instalar novamente o robot e ter um teste de validação.

# Guia Completo: Configuração de Máquina para Testes com Robot Framework + Playwright + VS Code

## 1. Conceitos Importantes

-   **Robot Framework**: framework de automação de testes.\
    → Não interage sozinho com Web/Api/Mobile --- precisa de
    *libraries*.\
-   Pode ser integrado com **Selenium**, **Playwright**, APIs, etc.\
-   **Playwright**: framework de automação de navegador.\
    → Para funcionar, precisa de **Node.js** instalado.

------------------------------------------------------------------------

## 2. Instalar Python e validar

Ao instalar, marque **Add Python to PATH**.

``` bash
python --version
pip --version
```

------------------------------------------------------------------------

## 3. Criar e ativar ambiente virtual (venv)

No diretório do projeto:

``` powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Atualizar ferramentas internas:

``` powershell
python -m pip install --upgrade pip setuptools wheel
```

------------------------------------------------------------------------

## 4. Instalar Node.js (LTS) + liberar PowerShell

Checar versões:

``` powershell
node -v
npm -v
```

Se der erro de script bloqueado (`npm.ps1`), liberar PowerShell:

``` powershell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Testar novamente:

``` powershell
npm -v
```

------------------------------------------------------------------------

## 5. Instalar Robot Framework + Browser Library

``` powershell
pip install robotframework
pip install robotframework-browser
```

------------------------------------------------------------------------

## 6. Inicializar Browser Library (Playwright + navegadores)

``` powershell
rfbrowser init
```

Isso baixa o Playwright e os navegadores necessários.

------------------------------------------------------------------------

## 7. Instalar VS Code + extensões

Instalar extensões recomendadas:

-   **Python**
-   **RobotCode (Robot Framework Language Server)**

------------------------------------------------------------------------

## 8. Estrutura básica do projeto (Page Objects)

    project/
    │   tests/
    │   │   login.robot
    │   resources/
    │   │   LoginPage.resource
    │   .venv/
    │   robot.yaml

------------------------------------------------------------------------

## 9. Exemplo mínimo

### Arquivo: `resources/LoginPage.resource`

``` robot
*** Keywords ***
Open Login Page
    New Browser  chromium
    New Page     https://exemplo.com/login

Do Login
    Fill Text    id=username    ${USER}
    Fill Text    id=password    ${PASS}
    Click        id=login-btn
```

### Arquivo: `tests/login.robot`

``` robot
*** Settings ***
Resource    ../resources/LoginPage.resource

*** Test Cases ***
Valid Login Test
    Open Login Page
    Do Login
```

Executar:

``` powershell
robot tests
```

------------------------------------------------------------------------

## 10. Dicas de Troubleshooting

-   Se o Browser Library falhar:

    ``` powershell
    rfbrowser init
    ```

-   Se o VS Code não reconhecer Robot:\
    reinstalar extensão **RobotCode**\

-   Se o PowerShell bloquear scripts:

    ``` powershell
    Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
    ```

------------------------------------------------------------------------