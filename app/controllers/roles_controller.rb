class RolesController < ApplicationController
  before_action :set_role, only: [:show, :update, :destroy]

  def index
    authorize Role
    @roles = Role.all
    render json: @roles
  end

  def show
    authorize @role
    render json: @role
  end

  def create
    @role = Role.new(role_params)
    authorize @role

    if @role.save
      render json: @role, status: :created
    else
      render json: { errors: @role.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize @role
    if @role.update(role_params)
      render json: @role
    else
      render json: { errors: @role.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @role
    @role.destroy
    head :no_content
  end

  private

  def set_role
    @role = Role.find(params[:id])
  end

  def role_params
    params.require(:role).permit(:name)
  end
end
# Isso define o controlador de funções com ações CRUD padrão e tratamento de erros.
# Ele está conectado ao modelo Role.rb para manipular os dados das funções.
# roles_controller.rb gerencia as operações relacionadas às funções na aplicação.
