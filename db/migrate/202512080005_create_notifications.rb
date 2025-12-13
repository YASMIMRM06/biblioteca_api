class CreateNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :notifications do |t|
      t.references :user, null: false, foreign_key: true
      t.string :message, null: false
      t.boolean :read, default: false
      t.timestamps
    end
  end
end
# Isso cria a tabela notifications com referência a usuários, mensagem obrigatória e um campo para indicar se a notificação foi lida.