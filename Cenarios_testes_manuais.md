# Testes manuais realizados em: https://cadastro.frenet.com.br/ usando o navegador Google Chrome


CENÁRIOS DE TESTE:

```gherkin
# language: pt
Funcionalidade: Realizar cadastro no sistema
  Como um novo usuário
  Eu quero fazer o cadastro no sistema
  Para acessar o meu painel

  Contexto:
    Dado que o usuário está na página de cadastro

  Cenário: Criar conta preenchendo todos os dados corretamente
    Dado que o usuário preencheu o campo "Nome" com "João da Silva"
    E preencheu o campo "E-mail" com "joao.silva@email.com"
    E preencheu o campo "Telefone" com "11999998888"
    E preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@123"
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso e o usuário deve visualizar uma mensagem de confirmação

  Cenário: Aceitar nome com caracteres acentuados
    Dado que o usuário preencheu o campo "Nome" com "José Antônio Gonçalves"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

  Cenário: Aceitar e-mail com subdomínio
    Dado que o usuário preencheu o campo "E-mail" com "usuario@contato.empresa.com.br"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

  Esquema do Cenário: Aceitar telefone em formato válido
    Dado que o usuário preencheu o campo "Telefone" com "<telefone>"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

    Exemplos:
      | telefone        |
      | 11999998888     |
      | (11) 99999-8888 |
      | 1133334444      |
      | (11) 3333-4444  |

  Cenário: Permitir cadastro ao confirmar uma senha idêntica
    Dado que o usuário preencheu o campo "Crie uma senha" com "MinhaSenha@123"
    E preencheu o campo "Confirme sua senha" com "MinhaSenha@123"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta deve ser criada com sucesso

  Cenário: Remover espaços desnecessários no início e no final dos dados
    Dado que o usuário preencheu o campo "Nome" com "  João da Silva  "
    E preencheu o campo "E-mail" com "  joao@email.com  "
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então o sistema deve desconsiderar os espaços no início e no final e a conta deve ser criada com sucesso

  Cenário: Tentar criar conta sem preencher nenhum campo
    Quando clicar no botão "Criar Conta"
    Então o sistema deve informar que os campos obrigatórios precisam ser preenchidos

  Esquema do Cenário: Tentar criar conta sem preencher um campo obrigatório
    Dado que o usuário preencheu todos os campos obrigatórios com dados válidos
    E deixou o campo "<campo>" vazio
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve exibir uma mensagem de obrigatoriedade no campo "<campo>"

    Exemplos:
      | campo              |
      | Nome               |
      | E-mail             |
      | Telefone           |
      | Crie uma senha     |
      | Confirme sua senha |

  Cenário: Tentar cadastrar nome contendo apenas números
    Dado que o usuário preencheu o campo "Nome" com "123456"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar que o nome é inválido

  Cenário: Tentar cadastrar nome contendo apenas espaços
    Dado que o usuário preencheu o campo "Nome" apenas com espaços
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar que o nome é obrigatório

  Cenário: Tentar cadastrar nome acima do limite permitido
    Dado que o usuário preencheu o campo "Nome" com uma quantidade de caracteres superior ao limite
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar o limite máximo permitido para o nome

  Esquema do Cenário: Tentar cadastrar um e-mail em formato inválido
    Dado que o usuário preencheu o campo "E-mail" com "<email>"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar que o e-mail é inválido

    Exemplos:
      | email              |
      | usuario            |
      | usuario@           |
      | @email.com         |
      | usuario@email      |
      | usuario email.com  |
      | usuario @email.com |
      | usuario@email..com |

  Cenário: Tentar cadastrar um e-mail já utilizado
    Dado que já existe uma conta cadastrada com o e-mail "joao@email.com"
    E o usuário preencheu o campo "E-mail" com "joao@email.com"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então uma nova conta não deve ser criada e o sistema deve informar que o e-mail já está cadastrado

  Cenário: Não diferenciar letras maiúsculas e minúsculas na duplicidade do e-mail
    Dado que já existe uma conta cadastrada com o e-mail "joao@email.com"
    E o usuário preencheu o campo "E-mail" com "JOAO@EMAIL.COM"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então uma nova conta não deve ser criada e o sistema deve informar que o e-mail já está cadastrado

  Esquema do Cenário: Tentar cadastrar um telefone inválido
    Dado que o usuário preencheu o campo "Telefone" com "<telefone>"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar que o telefone é inválido

    Exemplos:
      | telefone      |
      | 123           |
      | abcdefghijk   |
      | 1199999999999 |
      | 00000000000   |
      | 11-999        |

  Cenário: Tentar cadastrar telefone já utilizado
    Dado que já existe uma conta cadastrada com o telefone "11999998888"
    E o usuário preencheu o campo "Telefone" com "11999998888"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então uma nova conta não deve ser criada e o sistema deve informar que o telefone já está cadastrado

  Cenário: Tentar cadastrar uma senha menor que o tamanho mínimo
    Dado que o usuário preencheu o campo "Crie uma senha" com "Ab@12"
    E preencheu o campo "Confirme sua senha" com "Ab@12"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar o tamanho mínimo exigido para a senha

  Esquema do Cenário: Tentar cadastrar uma senha que não atende aos critérios de segurança
    Dado que o usuário preencheu o campo "Crie uma senha" com "<senha>"
    E preencheu o campo "Confirme sua senha" com "<senha>"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar os critérios necessários para a senha

    Exemplos:
      | senha    |
      | abcdefgh |
      | ABCDEFGH |
      | 12345678 |
      | Abcdefgh |
      | Abc12345 |

  Cenário: Tentar cadastrar senhas diferentes
    Dado que o usuário preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "Senha@456"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar que as senhas não coincidem

  Cenário: Validar diferenciação entre letras maiúsculas e minúsculas na confirmação da senha
    Dado que o usuário preencheu o campo "Crie uma senha" com "Senha@123"
    E preencheu o campo "Confirme sua senha" com "senha@123"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar que as senhas não coincidem

  Cenário: Tentar utilizar o e-mail como senha
    Dado que o usuário preencheu o campo "E-mail" com "joao@email.com"
    E preencheu o campo "Crie uma senha" com "joao@email.com"
    E preencheu o campo "Confirme sua senha" com "joao@email.com"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve informar que a senha é insegura

  Cenário: Tentar criar conta sem validar o reCAPTCHA
    Dado que o usuário preencheu todos os campos com dados válidos
    E não marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve solicitar a validação do reCAPTCHA

  Cenário: Tentar criar conta com o reCAPTCHA expirado
    Dado que o usuário preencheu todos os campos com dados válidos
    E validou o reCAPTCHA
    E a validação do reCAPTCHA expirou
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada e o sistema deve solicitar uma nova validação do reCAPTCHA

  Cenário: Impedir criação duplicada ao clicar várias vezes no botão
    Dado que o usuário preencheu todos os campos com dados válidos
    E validou o reCAPTCHA
    Quando clicar várias vezes rapidamente no botão "Criar Conta"
    Então apenas uma solicitação de cadastro deve ser processada e apenas uma conta deve ser criada

  Cenário: Apresentar erro quando o serviço de cadastro estiver indisponível
    Dado que o serviço responsável pelo cadastro está indisponível
    E o usuário preencheu todos os campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então a conta não deve ser criada, o sistema deve apresentar uma mensagem de indisponibilidade e os dados preenchidos devem permanecer no formulário

  Esquema do Cenário: Rejeitar conteúdo potencialmente malicioso
    Dado que o usuário preencheu o campo "<campo>" com "<conteudo>"
    E preencheu os demais campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando clicar no botão "Criar Conta"
    Então o conteúdo não deve ser executado, a aplicação não deve apresentar falha e o dado deve ser rejeitado ou tratado com segurança

    Exemplos:
      | campo  | conteudo                        |
      | Nome   | <script>alert('teste')</script> |
      | Nome   | ' OR '1'='1                     |
      | E-mail | <img src=x onerror=alert(1)>    |

  Cenário: Não exibir a senha em texto aberto
    Quando digitar uma senha no campo "Crie uma senha"
    Então os caracteres digitados devem ser mascarados e a senha não deve ser exibida em texto aberto

  Cenário: Não enviar a senha em parâmetros visíveis da URL
    Dado que o usuário preencheu todos os campos com dados válidos
    E marcou a opção "Não sou um robô"
    Quando enviar o formulário de cadastro
    Então a senha não deve aparecer na URL e os dados devem ser enviados por uma conexão segura
```
