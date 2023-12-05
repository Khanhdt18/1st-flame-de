class CreateCategories < ActiveRecord::Migration[7.0]
  def change
    create_table :categories do |t|
      t.string :category_1, null: false
      t.string :category_2
      t.string :category_3
      t.references :experience, null: false, foreign_key: true
    end
  end
end
