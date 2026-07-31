# Automação de Cadastro - Frenet

Projeto de automação E2E do fluxo de cadastro da Frenet, desenvolvido como desafio técnico de QA.

**URL sob teste:** [https://cadastro.frenet.com.br](https://cadastro.frenet.com.br)

---

## Stack

| Tecnologia | Uso |
|---|---|
| [Cypress](https://www.cypress.io/) | Automação E2E |
| [Cucumber / Gherkin](https://github.com/badeball/cypress-cucumber-preprocessor) | Cenários em linguagem de negócio |
| Page Object Model | Separação de seletores e ações |
| GitHub Actions | Pipeline CI |

---

## Pré-requisitos

- [Node.js](https://nodejs.org/) 18+ (recomendado 22)
- npm
- Google Chrome (para execução headless no CI / `npm run ci`)

---

## Instalação

```bash
git clone <url-do-repositorio>
cd projeto-automacao-frenet
npm install
```

---

## Como executar

### Interface interativa (recomendado para debug)

```bash
npm run cy:open
```

Na tela do Cypress, selecione **E2E Testing** → navegador → abra `cadastro.feature`.

### Headless (terminal)

```bash
# Todos os cenários
npm test

# Apenas smoke
npm run test:smoke

# Suíte regressiva
npm run test:regressivo

# Equivalente ao CI (Chrome + @smoke)
npm run ci
```

### Filtrar por tag

```bash
npx cypress run --env tags="@negativo"
npx cypress run --env tags="@nome and @negativo"
npx cypress run --env tags="not @recaptcha"
```

---

## Estrutura do projeto

```
├── .github/workflows/ci.yml          # Pipeline GitHub Actions
├── cypress/
│   ├── e2e/
│   │   ├── features/
│   │   │   └── cadastro.feature      # Cenários Gherkin
│   │   └── step_definitions/
│   │       └── cadastro.steps.js     # Steps (traduz Gherkin → Page)
│   └── support/
│       ├── pages/
│       │   └── cadastroPage.js       # Page Object (seletores + ações)
│       ├── commands.js
│       └── e2e.js
├── cypress.config.js
├── cypress.env.json                  # Massa de dados padrão
├── Cenarios_testes_manuais.md        # Documentação dos cenários manuais
└── package.json
```

### Responsabilidades por camada

| Camada | Responsabilidade |
|---|---|
| `.feature` | Regras de negócio em Gherkin |
| `steps` | Mapeamento Given/When/Then → Page Object |
| `cadastroPage.js` | Seletores e interações com a UI |
| `cypress.env.json` | Dados reutilizáveis (`usuarioValido`) |

---

## Decisões técnicas

### Cypress + Cucumber
Escolhido para unir automação estável no browser com cenários legíveis em português (Gherkin), alinhados ao documento de testes manuais.

### Page Object Model
Seletores e ações ficam na page; steps permanecem magros. Isso reduz duplicação e facilita manutenção quando o DOM muda.

### Tags (`@smoke`, `@regressivo`, `@negativo`, etc.)
Permitem executar subconjuntos no dia a dia e no CI, sem alterar o código.

### Validações de formulário sem reCAPTCHA
Foi identificado que várias mensagens de erro (nome, e-mail, celular, senhas) são disparadas ao preencher **Confirme sua senha**, sem precisar do captcha. Os cenários negativos de validação de campo foram modelados nesse fluxo, o que deixa a suíte mais estável e independente do Google reCAPTCHA.

### CI com `@smoke`
O pipeline roda smoke por padrão (mais rápido e com menos dependência de captcha). A suíte `@regressivo` pode ser disparada manualmente no Actions.

---

## Limitações e soluções propostas

### 1. Google reCAPTCHA
**Limitação:** Em produção, o checkbox vive em iframe do Google e frequentemente abre desafio de imagens, bloqueando bots.

**Impacto:** Cenários de sucesso completo (criar conta) e os que exigem captcha ficam instáveis.

**Soluções propostas:**
- Ambiente de QA/homologação com [chaves de teste do reCAPTCHA v2](https://developers.google.com/recaptcha/docs/faq)
- Flag/bypass de captcha no backend para usuários/ambientes de teste
- Manter no CI apenas cenários que validam o formulário sem depender do captcha

### 2. Cloudflare / bloqueio no domínio principal
**Limitação:** `https://frenet.com.br` pode retornar **403** para automação. O Cypress, por padrão, falha o `cy.visit()` quando o status não é 2xx — mesmo que a página carregue em seguida.

**Soluções aplicadas:**
- Uso de `https://cadastro.frenet.com.br` como `baseUrl` (URL direta do formulário de cadastro)
- Em paralelo, o acesso ao domínio principal também foi viabilizado com `failOnStatusCode: false` no `cy.visit()`, seguido de assert no conteúdo da tela:

```js
cy.visit('/', { failOnStatusCode: false })
cy.contains(/crie sua conta|criar conta/i, { timeout: 15000 }).should('be.visible')
```

Assim o teste não quebra no status 403 e só segue quando o formulário de fato está visível.

### 3. Criação real de conta / duplicidade
**Limitação:** Cenários de e-mail/telefone já cadastrados e de sucesso pleno dependem de massa de dados e efeitos colaterais no ambiente público.

**Soluções propostas:**
- API de preparação/limpeza de massa em ambiente de teste
- Interceptação de requests (`cy.intercept`) quando o objetivo for validar UI, não o backend real
- E-mails dinâmicos (timestamp/UUID) para evitar conflito em smoke de criação

### 4. Ambiente público
**Limitação:** Não há controle sobre disponibilidade, rate limit ou mudanças de layout.

**Solução proposta:** Preferir ambiente de staging dedicado à automação, com dados e configurações previsíveis.

---

## CI / GitHub Actions

Arquivo: `.github/workflows/ci.yml`

- Dispara em push e pull request nas branches `main`, `master` e `develop`
- Executa `npm ci` + Cypress no Chrome com tag `@smoke`
- Em falha, publica screenshots e vídeos como artifacts
- Permite execução manual com tag customizada (`workflow_dispatch`)

---

## Observações

Este projeto demonstra estrutura, organização e raciocínio técnico sobre automações em ambiente real. Parte dos cenários de sucesso pleno permanece limitada pelo reCAPTCHA de produção — ponto documentado acima com alternativas práticas para um ambiente controlado.

---

## Relatório de testes manuais

Nos testes manuais, foi verificado que **não existe validação de quantidade mínima ou máxima de caracteres**, o que impede a execução de testes de limite. No cadastro realizado em `https://frenet.com.br`, também não foram apresentadas as validações descritas acima.  
**Impacto:** médio/baixo.

Também foi identificado que, ao utilizar o mesmo e-mail em um novo cadastro, o usuário **não recebe mensagem de erro** em `https://frenet.com.br`, mas **recebe** em `https://cadastro.frenet.com.br`.  
**Impacto:** médio/baixo.

---

## Resumo

Os testes manuais foram realizados porque, para construir uma automação consistente, é necessário validar de forma exploratória e funcional o comportamento da aplicação — mapear limitações, erros e regras reais da interface. Assim, a automação fica alinhada às expectativas e ao que o sistema realmente faz.

Os achados deste relatório vieram de testes exploratórios. Sem documentação suficiente das regras de negócio e dos critérios de aceite, não seria possível aprofundar testes mais específicos com a mesma segurança.

Os demais testes que apresentaram resultados esperados foram devidamente automatizados.

---