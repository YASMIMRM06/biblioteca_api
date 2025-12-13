class CreateRoles < ActiveRecord::Migration[8.1]
  def change
    create_table :roles do |t|
      t.string :name, null: false
      t.timestamps
    end
    add_index :roles, :name, unique: true
  end
end

# Isso cria a tabela roles com um campo name obrigatório e um índice único para garantir que os nomes das funções sejam únicos.