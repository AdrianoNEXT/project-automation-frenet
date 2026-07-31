# language: pt
@cadastro @regressivo
Funcionalidade: Realizar cadastro no sistema
  Como um novo usuário
  Eu quero fazer o cadastro no sistema
  Para acessar o meu painel

  Contexto:
    Dado que o usuário está na página de cadastro

  @regressivo @smoke @positivo @sucesso
  Cenário: Criar conta preenchendo todos os dados corretamente
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso e o usuário deve visualizar uma mensagem de confirmação

  @regressivo @positivo @nome
  Cenário: Aceitar nome com caracteres acentuados
    Dado que o usuário preencheu o campo "Nome" com "José Antônio Gonçalves"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

  @regressivo @positivo @email
  Cenário: Aceitar e-mail com subdomínio
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "usuario@contato.empresa.com.br"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

  @regressivo @positivo @telefone
  Esquema do Cenário: Aceitar telefone em formato válido
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "<telefone>"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

    Exemplos:
      | telefone        |
      | 11999998888     |
      | (11) 99999-8888 |
      | 1133334444      |
      | (11) 3333-4444  |

  @regressivo @positivo @senha
  Cenário: Permitir cadastro ao confirmar uma senha idêntica
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "MinhaSenha@123"
    E preencheu o campo "Confirme sua senha" com "MinhaSenha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

  @regressivo @positivo @sanitizacao
  Cenário: Remover espaços desnecessários no início e no final dos dados
    Dado que o usuário preencheu o campo "Nome" com "  João da Silva  "
    E preencheu o campo "E-mail" com "  joao@email.com  "
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então o sistema deve desconsiderar os espaços no início e no final e a conta deve ser criada com sucesso

  # --- Validações de formulário (disparam ao preencher Confirme sua senha, sem captcha) ---

  @regressivo @smoke @negativo @nome
  Cenário: Exibir erro ao informar nome inválido
    Dado que o usuário preencheu o campo "Nome" com "asdasd"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    Quando preencher o campo "Confirme sua senha" com "Senha@123"
    Então o sistema deve exibir a mensagem de erro "Digite seu nome completo." no campo "Nome"

  @regressivo @negativo @nome
  Cenário: Exibir erro ao informar nome contendo apenas números
    Dado que o usuário preencheu o campo "Nome" com "123456"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    Quando preencher o campo "Confirme sua senha" com "Senha@123"
    Então o sistema deve exibir a mensagem de erro "Digite seu nome completo." no campo "Nome"

  @regressivo @negativo @nome @obrigatoriedade
  Cenário: Exibir erro ao informar nome contendo apenas espaços
    Dado que o usuário preencheu o campo "Nome" apenas com espaços
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    Quando preencher o campo "Confirme sua senha" com "Senha@123"
    Então o sistema deve exibir a mensagem de erro "Digite seu nome completo." no campo "Nome"

  @regressivo @negativo @email @formato
  Esquema do Cenário: Exibir erro ao informar e-mail em formato inválido
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "<email>"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    Quando preencher o campo "Confirme sua senha" com "Senha@123"
    Então o sistema deve exibir a mensagem de erro "Digite um e-mail válido." no campo "E-mail"

    Exemplos:
      | email              |
      | usuario            |
      | usuario@           |
      | @email.com         |
      | usuario@email      |
      | usuario email.com  |
      | usuario @email.com |
      | usuario@email..com |
      | asdasdas           |

  @regressivo @negativo @telefone @formato
  Esquema do Cenário: Exibir erro ao informar telefone inválido
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "<telefone>"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    Quando preencher o campo "Confirme sua senha" com "Senha@123"
    Então o sistema deve exibir a mensagem de erro "Informe um número de celular válido." no campo "Telefone"

    Exemplos:
      | telefone      |
      | 123           |
      | (12) 333      |
      | abcdefghijk   |
      | 1199999999999 |
      | 00000000000   |
      | 11-999        |

  @regressivo @smoke @negativo @senha @confirmacao
  Cenário: Exibir erro ao confirmar senha diferente
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    Quando preencher o campo "Confirme sua senha" com "Senha@456"
    Então o sistema deve exibir a mensagem de erro "Senhas não conferem" no campo "Confirme sua senha"

  @regressivo @negativo @senha @confirmacao
  Cenário: Exibir erro ao confirmar senha com diferença de maiúsculas e minúsculas
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    Quando preencher o campo "Confirme sua senha" com "senha@123"
    Então o sistema deve exibir a mensagem de erro "Senhas não conferem" no campo "Confirme sua senha"

  @regressivo @negativo @senha @limite
  Cenário: Exibir erro ao informar senha menor que o tamanho mínimo
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Ab@12"
    Quando preencher o campo "Confirme sua senha" com "Ab@12"
    Então o sistema deve exibir mensagem de erro no campo "Crie uma senha"

  @regressivo @negativo @senha @criterios
  Esquema do Cenário: Exibir erro ao informar senha que não atende aos critérios
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "<senha>"
    Quando preencher o campo "Confirme sua senha" com "<senha>"
    Então o sistema deve exibir mensagem de erro no campo "Crie uma senha"

    Exemplos:
      | senha    |
      | abcdefgh |
      | ABCDEFGH |
      | 12345678 |
      | Abcdefgh |
      | Abc12345 |

  # --- Cenários que ainda dependem de submit / captcha / backend ---

  @regressivo @smoke @negativo @obrigatoriedade
  Cenário: Tentar criar conta sem preencher nenhum campo
    Quando clicar no botão "Criar Conta"
    Então o sistema deve informar que os campos obrigatórios precisam ser preenchidos

  @regressivo @negativo @email @duplicidade
  Cenário: Tentar cadastrar um e-mail já utilizado
    Dado que já existe uma conta cadastrada com o e-mail "joao@email.com"
    E o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então uma nova conta não deve ser criada e o sistema deve informar que o e-mail já está cadastrado

  @regressivo @smoke @negativo @recaptcha
  Cenário: Tentar criar conta sem validar o reCAPTCHA
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E não marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve solicitar a validação do reCAPTCHA

  @regressivo @smoke @seguranca @ux @senha
  Cenário: Não exibir a senha em texto aberto
    Quando digitar uma senha no campo "Crie uma senha"
    Então os caracteres digitados devem ser mascarados e a senha não deve ser exibida em texto aberto
