## **1️⃣ Iniciar o servidor Rails dentro do Docker**

Como você já tem o `docker-compose.yml`, o comando para iniciar o servidor é:

```bash
docker-compose up --build
```

* `--build` garante que, se você alterou gems, Dockerfile ou Gemfile, o container seja rebuildado.
* Depois disso, o Rails estará rodando em `http://localhost:8000`.

Para acessar o console Rails dentro do container:

```bash
docker exec -it biblioteca_api bash
rails console
```

Para rodar testes:

```bash
rails test
```

---

## **2️⃣ Pundit: o que falta para terminar**

1. **Criar policies** para cada recurso que precisa de autorização:

Exemplo `BookPolicy`:

```ruby
class BookPolicy < ApplicationPolicy
  def create?
    user.admin?
  end

  def update?
    user.admin?
  end

  def destroy?
    user.admin?
  end

  def show?
    true
  end

  def index?
    true
  end
end
```

2. **Incluir Pundit no ApplicationController** (se ainda não fez):

```ruby
class ApplicationController < ActionController::API
  include Pundit

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def user_not_authorized
    render json: { error: "Acesso negado" }, status: :forbidden
  end
end
```

3. **Usar `authorize` nos controllers**:

Exemplo em `BooksController`:

```ruby
def create
  @book = Book.new(book_params)
  authorize @book
  if @book.save
    render json: @book, status: :created
  else
    render json: @book.errors, status: :unprocessable_entity
  end
end
```

4. **Definir roles no modelo User**:

```ruby
class User < ApplicationRecord
  belongs_to :role

  def admin?
    role.name == 'admin'
  end

  def student?
    role.name == 'student'
  end
end
```

5. **Seeds para roles e usuário admin** (para testes rápidos):

```ruby
Role.create([{ name: 'admin' }, { name: 'student' }])
User.create(name: "Admin", email: "admin@example.com", password: "123456", role_id: 1)
```

---

## **3️⃣ Configurar login/registro com JWT**

Você já fez:

* Classe `JwtService` para gerar e validar tokens
* `SessionsController` para login
* `UsersController#create` para registro

Verifique se **`ApplicationController` já inclui `authenticate_request`**:

```ruby
before_action :authenticate_request

def authenticate_request
  header = request.headers['Authorization']
  header = header.split(' ').last if header
  decoded = JwtService.decode(header)
  @current_user = User.find(decoded[:user_id])
rescue
  render json: { error: 'Token inválido ou expirado' }, status: :unauthorized
end
```

---

## **4️⃣ Próximos passos para finalizar o projeto**

1. **Completar Pundit** em todos os controllers (Books, Borrowings, Notifications, Users).
2. **Testar todas as rotas no Postman** com JWT e roles:

   * Usuário normal não pode criar/deletar livros.
   * Admin pode criar/deletar livros.
   * Empréstimos e notificações acessíveis apenas para usuários autenticados.
3. **Implementar envio de e-mail** com ActionMailer:

   * Ex.: confirmação de registro ou notificação de empréstimo.
4. **Documentação da API**:

   * Usar `rswag` para gerar Swagger ou exportar collection Postman.
5. **README final**:

   * Instruções de setup, variáveis de ambiente, JWT_SECRET, como rodar testes, endpoints.
6. **Gravar vídeo**:

   * Demonstração mínima de 3 minutos mostrando autenticação, roles, CRUD e envio de e-mail.

---

## **5️⃣ Checklist final**

* [+-] JWT funcionando em todas as rotas protegidas
* [+-] Policies do Pundit aplicadas corretamente
* [ ] Envio de e-mail funcionando (registro ou notificação)
* [+-] Testes passando
* [+-] Documentação Swagger ou Postman collection completa
* [+-] README atualizado com instruções de setup e uso
* [ ] Vídeo de demonstração

---

provisorio
