class BookPolicy < ApplicationPolicy
  def create?
    admin?
  end

  def update?
    admin?
  end

  def destroy?
    admin?
  end

  def show?
    true
  end

  def index?
    true
  end
end
# Isso define a política de autorização para o modelo Book usando Pundit.
# Apenas usuários com a função "admin" podem criar, atualizar e deletar livros,
# enquanto todos os usuários autenticados podem visualizar e listar livros. 
# book_policy.rb controla o acesso ao modelo Book com base na função do usuário.
