class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    raise Pundit::NotAuthorizedError, "Usuário precisa estar logado" unless user
    @user = user
    @record = record
  end

  def index?
    false
  end

  def show?
    false
  end

  def create?
    false
  end

  def update?
    false
  end

  def destroy?
    false
  end

  # Controle por role
  def admin?
    user.role&.name == "admin"
  end
end
# Isso define a política de autorização base para todos os modelos usando Pundit.
# Ele verifica se o usuário está logado e fornece métodos padrão para ações CRUD.
# application_policy.rb serve como a classe pai para outras políticas de modelos na aplicação.