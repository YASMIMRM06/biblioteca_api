class BorrowingsController < ApplicationController
  def index
    authorize Borrowing
    render json: Borrowing.all
  end

  def show
    borrowing = Borrowing.find(params[:id])
    authorize borrowing
    render json: borrowing
  end

  def create
    borrowing = Borrowing.new(borrowing_params)
    authorize borrowing
    borrowing.save!
    render json: borrowing, status: :created
  end

  def update
    borrowing = Borrowing.find(params[:id])
    authorize borrowing
    borrowing.update!(borrowing_params)
    render json: borrowing
  end

  def destroy
    borrowing = Borrowing.find(params[:id])
    authorize borrowing
    borrowing.destroy
    head :no_content
  end

  private

  def borrowing_params
    params.require(:borrowing).permit(:user_id, :book_id, :returned_at)
  end
end
# Isso define a política de autorização para o modelo Borrowing usando Pundit.
# Apenas usuários com a função "admin" podem gerenciar empréstimos,
# incluindo listar, visualizar, criar, atualizar e deletar empréstimos.
# borrowing_policy.rb controla o acesso ao modelo Borrowing com base na função do usuário.