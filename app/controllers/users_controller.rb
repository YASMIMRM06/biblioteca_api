class UsersController < ApplicationController
  before_action :set_user, only: [:show, :update, :destroy]

  def index
    authorize User
    @users = User.all
    render json: @users
  end

  def show
    authorize @user
    render json: @user
  end

  def create
    @user = User.new(user_params)
    authorize @user

    if @user.save
      render json: @user, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize @user
    if @user.update(user_params)
      render json: @user
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @user
    @user.destroy
    head :no_content
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :role_id)
  end
end
# Isso define o controlador de usuários com ações CRUD padrão e tratamento de erros.
# Ele está conectado ao modelo User.rb para manipular os dados dos usuários.7
# users_controller.rb gerencia as operações relacionadas aos usuários na aplicação.
