class Book < ApplicationRecord
  has_many :borrowings
  validates :title, :author, presence: true
end
# == Schema Informacoes
# Table name: books
#  id         :bigint           not null, primary key
#  title      :string           not null
#  author     :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
# Isso define o modelo de livro com associações e validações de presença para título e autor.