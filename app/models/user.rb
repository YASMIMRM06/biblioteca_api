class User < ApplicationRecord
  has_secure_password
  belongs_to :role
  has_many :borrowings
  has_many :notifications

  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
end

# == Schema Informacoes
# Table name: users
#  id              :bigint           not null, primary key
#  name            :string           not null
#  email           :string           not null
#  password_digest :string           not null
#  role_id         :bigint           not null, foreign key
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
# Isso define o modelo de usuário com autenticação segura, associações e validações.