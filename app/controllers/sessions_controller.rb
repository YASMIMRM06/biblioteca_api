class SessionsController < ApplicationController
  skip_before_action :authenticate_request, only: [:create, :register]

  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = JwtServices.encode({ user_id: user.id })
      render json: {
        token: token,
        user: {
          id: user.id,
          name: user.name,
          email: user.email,
          role: user.role.name
        }
      }, status: :ok
    else
      render json: { error: "Email ou senha inválidos" }, status: :unauthorized
    end
  end

  def register
    user = User.new(
      name: params[:name],
      email: params[:email],
      password: params[:password],
      role_id: params[:role_id]
    )

    if user.save
      token = JwtServices.encode({ user_id: user.id })
      render json: { user: user, token: token }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
# Isso define o controlador de sessões para autenticação de usuários.
# Ele permite que os usuários façam login e se registrem, gerando tokens JWT para