class BorrowingsController < ApplicationController
  before_action :set_borrowing, only: [:show, :update, :destroy]

  def index
    authorize Borrowing
    @borrowings = policy_scope(Borrowing)
    render json: @borrowings
  end

  def show
    authorize @borrowing
    render json: @borrowing
  end

  def create
    @borrowing = Borrowing.new(borrowing_params.merge(borrowed_at: Time.current))
    authorize @borrowing

    if @borrowing.save
      render json: @borrowing, status: :created
    else
      render json: { errors: @borrowing.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize @borrowing
    render json: { error: "Usuários não podem alterar empréstimos" }, status: :forbidden
  end

  def destroy
    authorize @borrowing
    @borrowing.destroy
    head :no_content
  end

  private

  def set_borrowing
    @borrowing = Borrowing.find(params[:id])
  end

  def borrowing_params
    params.require(:borrowing).permit(:user_id, :book_id, :returned_at)
  end
end
# Isso define o controlador de empréstimos com ações CRUD padrão e tratamento de erros.
# Ele está conectado ao modelo Borrowing.rb para manipular os dados dos empréstimos.
# borrowings_controller.rb gerencia as operações relacionadas aos empréstimos na aplicação.