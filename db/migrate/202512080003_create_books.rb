class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.integer :year
      t.timestamps
    end
  end
end
# Isso cria a tabela books com campos para título, autor e ano de publicação.
