class RolesController < ApplicationController
  def index
    authorize Role
    render json: Role.all
  end

  def show
    role = Role.find(params[:id])
    authorize role
    render json: role
  end

  def create
    role = Role.new(role_params)
    authorize role
    role.save!
    render json: role, status: :created
  end

  def update
    role = Role.find(params[:id])
    authorize role
    role.update!(role_params)
    render json: role
  end

  def destroy
    role = Role.find(params[:id])
    authorize role
    role.destroy
    head :no_content
  end

  private

  def role_params
    params.require(:role).permit(:name)
  end
end
# Isso define a política de autorização para o modelo Role usando Pundit.
# Apenas usuários com a função "admin" podem gerenciar funções,
# incluindo listar, visualizar, criar, atualizar e deletar funções.
# role_policy.rb controla o acesso ao modelo Role com base na função do usuário.