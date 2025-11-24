# História do Produto — Compra Completa no SauceDemo

**Contexto / Resumo (PO)**
Como Product Owner, eu quero que o usuário consiga efetuar uma compra completa no site SauceDemo de forma confiável, para que possamos validar o fluxo de compra automatizado no ambiente de teste.

**Narrativa (User Story)**
- **Como**: um usuário autenticado
- **Quero**: adicionar um item ao carrinho e finalizar a compra
- **Para**: receber a confirmação do pedido e voltar à tela de produtos

**Critérios de Aceitação**
- **AC1**: O usuário consegue efetuar login com as credenciais válidas `standard_user` / `secret_sauce`.
- **AC2**: O usuário consegue selecionar um produto e adicioná-lo ao carrinho.
- **AC3**: O usuário consegue navegar até o carrinho e iniciar o checkout.
- **AC4**: Durante o checkout, o usuário fornece nome, sobrenome e código postal válidos e conclui o pedido.
- **AC5**: Após finalizar, a aplicação mostra a tela de confirmação e permite retornar à lista de produtos.

**Dados de Teste**
- **username**: `standard_user`
- **password**: `secret_sauce`
- **produto**: (usar o id `item_4_title_link` no fluxo atual)
- **first-name**: `TesteRobot`
- **last-name**: `Playwright`
- **postal-code**: `88888-888`

**Cenário Principal (BDD)**
Cenário: Compra completa de um item
  Dado que estou na página de login de SauceDemo
  E eu tenho as credenciais válidas `standard_user` / `secret_sauce`
  Quando eu faço login
  Então eu vejo a página de produtos (inventário)

  Quando eu seleciono o item identificado por `id="item_4_title_link"`
  E eu clico em `id="add-to-cart"` para adicionar ao carrinho
  E eu abro o carrinho clicando em `id="shopping_cart_container"`
  E eu inicio o checkout clicando em `id="checkout"`

  E eu preencho `id="first-name"` com `TesteRobot`
  E eu preencho `id="last-name"` com `Playwright`
  E eu preencho `id="postal-code"` com `88888-888`
  E eu clico em `id="finish"` para finalizar o pedido

  Então eu vejo a página de confirmação do pedido
  E eu clico em `id="back-to-products"`
  Então eu retorno à página de produtos

**Cenários Alternativos / Notas**
- Se o login falhar, o teste deve falhar imediatamente com mensagem clara.
- Validar a presença do container de produtos usando o seletor `[data-test="inventory-container"]` para evitar problemas com duplicidade de ids.
- Inserir screenshots e logs em caso de falha para facilitar investigação.

**Mapeamento para Page Objects (recursos do projeto)**
- `resources/LoginPage.resource`:
  - `Open Login Page` -> abre a URL `https://www.saucedemo.com`
  - `Login As Standard User` -> preenche `id=user-name`, `id=password` e clica em `id=login-button` (aguarda `[data-test="inventory-container"]`).

- `resources/ProductsPage.resource`:
  - `Select Product` -> `Click    id=item_4_title_link`
  - `Add Product To Cart` -> `Click    id=add-to-cart`
  - `Go To Cart` -> `Click    id=shopping_cart_container`

- `resources/CartPage.resource`:
  - `Checkout` -> `Click    id=checkout`

- `resources/CheckoutPage.resource`:
  - `Fill Checkout Info` -> preenche `id=first-name`, `id=last-name`, `id=postal-code` e clica em `id=continue`

- `resources/CheckoutOverviewPage.resource`:
  - `Finish Order` -> `Click    id=finish`

- `resources/CheckoutCompletePage.resource`:
  - `Back To Products` -> `Click    id=back-to-products` e aguarda `[data-test="inventory-container"]`

**Critérios de Aceitação Técnicos (QA/Engenharia)**
- O teste deve usar seletores robustos (favor `data-test` quando disponível) e evitar seletores ambíguos.
- O teste deve capturar screenshot ao falhar e salvar logs em `results/`.
- Usar o padrão Page Object com resources separados por página (já implementado em `resources/`).
- Incluir um teardown que feche o browser para não acumular processos.

**Passos de Execução (para QA/Dev)**
- Subir um ambiente local ou executar contra `https://www.saucedemo.com` (ambiente de teste público).
- Executar o teste Robot:

  ```powershell
  cd 'c:\Users\Lauro\Desktop\Robot Framework\robot-framework-reutilizavel-main'
  & 'c:\Users\Lauro\Desktop\Robot Framework\robot-project\.venv\Scripts\python.exe' -m robot -d results tests\saucedemo.robot
  ```

**Observações / Riscos**
- O site `saucedemo.com` é uma aplicação de teste público; alterações no DOM podem exigir atualização dos seletores.
- Em caso de flakiness (instabilidade), adicionar pequenas esperas inteligentes (`Wait For Elements State`) em pontos críticos.

**Prioridade**: Alta — fluxo crítico de compra

---

Arquivo relacionado no repositório: `docs/saucedemo_purchase_story.md`
