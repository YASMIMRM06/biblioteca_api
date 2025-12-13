class ApplicationController < ActionController::API
  include Pundit::Authorization

  before_action :authenticate_request

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def authenticate_request
    header = request.headers["Authorization"]

    if header.blank?
      render json: { error: "Token não fornecido" }, status: :unauthorized
      return
    end

    begin
      token = header.split(" ").last
      decoded = JwtServices.decode(token)
      @current_user = User.find(decoded["user_id"])
    rescue JWT::DecodeError
      render json: { error: "Token inválido" }, status: :unauthorized
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Usuário não encontrado" }, status: :unauthorized
    end
  end

  def current_user
    @current_user
  end

  def user_not_authorized
    render json: { error: "Acesso negado" }, status: :forbidden
  end
end
# Isso define o controlador base da aplicação, incluindo autenticação e autorização.
# Ele utiliza JWT para autenticar usuários e Pundit para gerenciar permissões de acesso.
# Todos os outros controladores herdarão deste controlador para garantir segurança consistente.