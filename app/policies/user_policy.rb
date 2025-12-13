class UserPolicy < ApplicationPolicy

  def index?
    admin?
  end

  def show?
    admin? || user.id == record.id
  end

  def create?
    admin?
  end

  def update?
    admin? || user.id == record.id
  end

  def destroy?
    admin?
  end
end
