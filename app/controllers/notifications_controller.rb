class NotificationsController < ApplicationController
  before_action :set_notification, only: [:show]

  def index
    authorize Notification
    @notifications = policy_scope(Notification)
    render json: @notifications
  end

  def show
    authorize @notification
    render json: @notification
  end

  def create
    @notification = Notification.new(notification_params)
    authorize @notification

    if @notification.save
      render json: @notification, status: :created
    else
      render json: { errors: @notification.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_notification
    @notification = Notification.find(params[:id])
  end

  def notification_params
    params.require(:notification).permit(:user_id, :message, :read)
  end
end
# Isso define o controlador de notificações com ações padrão para listar, visualizar e criar notificações.
# Ele está conectado ao modelo Notification.rb para manipular os dados das notificações.
# notifications_controller.rb gerencia as operações relacionadas às notificações na aplicação.
