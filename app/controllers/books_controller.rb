class BooksController < ApplicationController
  before_action :set_book, only: [:show, :update, :destroy]

  def index
    authorize Book
    @books = Book.all
    render json: @books
  end

  def show
    authorize @book
    render json: @book
  end

  def create
    @book = Book.new(book_params)
    authorize @book
    if @book.save
      render json: @book, status: :created
    else
      render json: { errors: @book.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    authorize @book
    if @book.update(book_params)
      render json: @book
    else
      render json: { errors: @book.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @book
    @book.destroy
    head :no_content
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :author, :year)
  end
end
# Isso define o controlador para o modelo Book, incluindo ações para listar,
# mostrar, criar, atualizar e deletar livros. Cada ação utiliza Pundit para
# autorizar o acesso com base na política definida em book_policy.rb.