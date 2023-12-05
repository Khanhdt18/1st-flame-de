class CreateConversations < ActiveRecord::Migration[7.0]
  def change
    create_table :conversations do |t|
      t.string :service_user
      t.string :service_provider
      t.datetime :last_update
      t.references :experience, null: false, foreign_key: true

      t.timestamps
    end
  end
end
