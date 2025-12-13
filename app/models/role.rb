class Role < ApplicationRecord
  has_many :users
  validates :name, presence: true, uniqueness: true
end
# == Schema Informacoes
# Table name: roles
#  id         :bigint           not null, primary key
#  name       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
# Isso define o modelo de função com associação a usuários e validação da presença e unicidade do nome.