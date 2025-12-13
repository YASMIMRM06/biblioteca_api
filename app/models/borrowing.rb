class Borrowing < ApplicationRecord
  belongs_to :user
  belongs_to :book
  validates :borrowed_at, presence: true
end

# == Schema Informacoes
# Table name: borrowings
#  id          :bigint           not null, primary key
#  user_id     :bigint           not null, foreign key
#  book_id     :bigint           not null, foreign key
#  borrowed_at :datetime         not null
#  returned_at :datetime
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
# Isso define o modelo de empréstimo com associações a usuários e livros, além de validação da data de empréstimo.