class BorrowingPolicy < ApplicationPolicy

  def index?
    admin? || user?
  end

  def show?
    admin? || record.user_id == user.id
  end

  def create?
    admin? || user? || student?
  end

  def update?
    admin? || record.user_id == user.id
  end

  def destroy?
    admin?
  end
end
