class CreateWorkspaces < ActiveRecord::Migration[8.1]
  def change
    create_table :workspaces do |t|
      t.string :name
      t.references :user, null: false, foreign_key: true
      t.text :description
      t.string :icon
      t.string :color
      t.string :visibility
      t.integer :sort_order
      t.boolean :pinned

      t.timestamps
    end
  end
end
