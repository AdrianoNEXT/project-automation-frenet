import { Given, When, Then } from '@badeball/cypress-cucumber-preprocessor'
import { cadastroPage } from '../../support/pages/cadastroPage'

Given('que o usuário está na página de cadastro', () => {
  cadastroPage.visitar()
})

Given('que o usuário preencheu o campo {string} com {string}', (campo, valor) => {
  cadastroPage.preencher(campo, valor)
})

Given('preencheu o campo {string} com {string}', (campo, valor) => {
  cadastroPage.preencher(campo, valor)
})

Given('o usuário preencheu o campo {string} com {string}', (campo, valor) => {
  cadastroPage.preencher(campo, valor)
})

Given('deixou o campo {string} vazio', (campo) => {
  cadastroPage.limpar(campo)
})

Given('que o usuário preencheu o campo {string} apenas com espaços', (campo) => {
  cadastroPage.preencher(campo, '   ')
})

Given('que já existe uma conta cadastrada com o e-mail {string}', (email) => {
  cy.wrap(email).as('emailExistente')
})

Given('marcou a opção {string}', () => {
  cadastroPage.marcarRecaptcha()
})

Given('não marcou a opção {string}', () => {})

When('preencher o campo {string} com {string}', (campo, valor) => {
  cadastroPage.preencher(campo, valor)
})

When('clicar no botão {string}', (botao) => {
  cadastroPage.clicarBotao(botao)
})

When('digitar uma senha no campo {string}', (campo) => {
  cadastroPage.preencher(campo, Cypress.env('usuarioValido')['Crie uma senha'])
})

Then(
  'o sistema deve exibir a mensagem de erro {string} no campo {string}',
  (mensagem, campo) => {
    cadastroPage.mensagemErro(campo).should('be.visible').and('contain.text', mensagem)
  }
)

Then('o sistema deve exibir mensagem de erro no campo {string}', (campo) => {
  cadastroPage.mensagemErro(campo).should('be.visible').and('not.be.empty')
})

Then(
  'a conta deve ser criada com sucesso e o usuário deve visualizar uma mensagem de confirmação',
  () => {
    cy.contains(/sucesso|confirmação|conta criada/i).should('be.visible')
  }
)

Then('a conta deve ser criada com sucesso', () => {
  cy.contains(/sucesso|conta criada/i).should('be.visible')
})

Then(
  'o sistema deve desconsiderar os espaços no início e no final e a conta deve ser criada com sucesso',
  () => {
    cy.contains(/sucesso|conta criada/i).should('be.visible')
  }
)

Then(
  'o sistema deve informar que os campos obrigatórios precisam ser preenchidos',
  () => {
    cy.contains(/obrigatór|digite|informe|preench/i).should('be.visible')
  }
)

Then(
  'uma nova conta não deve ser criada e o sistema deve informar que o e-mail já está cadastrado',
  () => {
    cy.contains(/e-?mail.*já.*(cadastr|utiliz)/i).should('be.visible')
  }
)

Then(
  'a conta não deve ser criada e o sistema deve solicitar a validação do reCAPTCHA',
  () => {
    cy.contains(/robô|recaptcha|captcha/i).should('be.visible')
  }
)

Then(
  'os caracteres digitados devem ser mascarados e a senha não deve ser exibida em texto aberto',
  () => {
    cadastroPage.campo('Crie uma senha').should('have.attr', 'type', 'password')
  }
)
