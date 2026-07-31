const campos = {
  Nome: '#Name',
  'E-mail': '#Email',
  Telefone: '#Cellphone',
  'Crie uma senha': '#Password',
  'Confirme sua senha': '#ConfirmPassword',
}

const mensagensErro = {
  Nome: '#Name_msg',
  'E-mail': '#Email_msg',
  Telefone: '#Cellphone_msg',
  'Crie uma senha': '#Password_msg',
  'Confirme sua senha': '#ConfirmPassword_msg',
}

const dadosValidos = () => Cypress.env('usuarioValido')

export const cadastroPage = {
  visitar() {
    cy.visit('/', { failOnStatusCode: false })
    cy.contains(/crie sua conta|criar conta/i, { timeout: 15000 }).should('be.visible')
  },

  campo(nome) {
    return cy.get(campos[nome]).should('be.visible')
  },

  mensagemErro(campo) {
    return cy.get(mensagensErro[campo])
  },

  preencher(nome, valor) {
    this.campo(nome).clear().type(valor).blur()
  },

  limpar(nome) {
    this.campo(nome).clear()
  },

  preencherFormulario(dados = dadosValidos()) {
    Object.entries(dados).forEach(([nome, valor]) => this.preencher(nome, valor))
  },

  preencherRestante() {
    Object.entries(dadosValidos()).forEach(([nome, valor]) => {
      this.campo(nome).then(($el) => {
        if (!$el.val()) cy.wrap($el).clear().type(valor)
      })
    })
  },

  marcarRecaptcha() {
    cy.get('iframe[src*="recaptcha"]', { timeout: 15000 })
      .first()
      .its('0.contentDocument.body')
      .should('not.be.empty')
      .then(cy.wrap)
      .find('#recaptcha-anchor')
      .click()
  },

  clicarBotao(texto) {
    cy.contains('button', texto).click()
  },
}
