class NotificationPolicy < ApplicationPolicy

  def index?
    admin? || user? || student?
  end

  def show?
    admin? || record.user_id == user.id
  end

  def create?
    admin?
  end

  def update?
    admin?
  end

  def destroy?
    admin?
  end
end
