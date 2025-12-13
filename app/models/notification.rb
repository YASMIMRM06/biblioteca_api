class Notification < ApplicationRecord
  belongs_to :user
  validates :message, presence: true
end
# == Schema Informacoes
# Table name: notifications
#  id         :bigint           not null, primary key
#  user_id    :bigint           not null, foreign key
#  message    :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
# Isso define o modelo de notificação com associação a usuários e validação da presença da mensagem.