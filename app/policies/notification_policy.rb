class NotificationsController < ApplicationController
  def index
    notifications = Notification.where(user_id: current_user.id)
    authorize notifications
    render json: notifications
  end

  def show
    notification = Notification.find(params[:id])
    authorize notification
    render json: notification
  end

  def create
    notification = Notification.new(notification_params)
    authorize notification
    notification.save!
    render json: notification, status: :created
  end

  private

  def notification_params
    params.require(:notification).permit(:user_id, :message, :read)
  end
end
# Isso define a política de autorização para o modelo Notification usando Pundit.
# Usuários podem listar e visualizar apenas suas próprias notificações.
# Apenas usuários com a função "admin" podem criar notificações.
# notification_policy.rb controla o acesso ao modelo Notification com base na função do usuário.