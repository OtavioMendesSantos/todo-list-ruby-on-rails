# To-Do List API (Ruby on Rails + Postgres)

API RESTful para gerenciamento de tarefas com autenticação JWT.

## Tecnologias

- **Framework:** [Ruby on Rails](https://rubyonrails.org/) (v7.0+) em modo API.
- **Linguagem:** [Ruby](https://www.ruby-lang.org/) (v3.2.2).
- **Banco de Dados:** [PostgreSQL](https://www.postgresql.org/) - Banco de dados relacional.
- **Autenticação:** [JWT (JSON Web Token)](https://jwt.io/) via gem `jwt`.
- **Segurança:** [Bcrypt](https://github.com/bcrypt-ruby/bcrypt-ruby) para hashing de senhas.
- **Containerização:** [Docker](https://www.docker.com/) & [Docker Compose](https://docs.docker.com/compose/).
- **API Client:** [Bruno](https://usebruno.com/) para testes e documentação de endpoints.

## Estrutura do Projeto

O projeto segue a estrutura padrão do Rails API com algumas customizações:

```bash
todo-list-ruby-on-rails/
├─ app/
│  ├─ controllers/                 // Lógica de recepção de requisições e respostas.
│  │  ├─ application_controller.rb // Filtros globais e autenticação JWT.
│  │  ├─ auth_controller.rb        // Registro e Login.
│  │  └─ tasks_controller.rb       // CRUD de Tarefas.
│  ├─ models/                      // Definições das entidades (User, Task) e validações.
│  │  ├─ task.rb
│  │  └─ user.rb
│  └─ services/                    // Objetos de serviço (ex: JsonWebToken).
│     └─ json_web_token.rb
├─ bruno/                          // Coleção de requisições para o [Bruno API Client](https://usebruno.com/).
├─ config/                         // Configurações da aplicação e rotas.
├─ db/                             // Migrations e schema do banco de dados.
├─ Dockerfile                      // Configuração da imagem Docker.
└─ docker-compose.yml              // Orquestração do banco de dados e da API.
```

## Pré-requisitos

- Docker e Docker Compose instalados.

## Configuração

1. O `docker-compose.yml` já possui valores padrão para desenvolvimento, mas você pode criar um `.env` na raiz se desejar customizar:

   ```env
   POSTGRES_USER=postgres
   POSTGRES_PASSWORD=postgres
   JWT_SECRET_KEY=sua_chave_secreta_aqui
   ```

## Como Rodar

1. Subir os containers:

   ```bash
   docker compose up --build
   ```

2. Criar e migrar o banco de dados (na primeira execução):

   ```bash
   docker compose run app rails db:create db:migrate
   ```

A API estará disponível em `http://localhost:3000`.

## Endpoints Principais

### Autenticação

- `POST /auth/register`: Registro de usuário.
- `POST /auth/login`: Login para receber o token.

### Tarefas (Requer Header `Authorization: Bearer <token>`)

- `GET /tasks`: Lista todas as tarefas do usuário logado.
- `POST /tasks`: Cria uma nova tarefa.
- `PATCH /tasks/:id/complete`: Alterna o status de conclusão de uma tarefa.
- `DELETE /tasks/:id`: Remove uma tarefa.

## Coleção de API

A pasta `bruno/` contém uma coleção que pode ser importada no Bruno para testar os endpoints facilmente.
