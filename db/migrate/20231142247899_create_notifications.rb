class CreateNotifications < ActiveRecord::Migration[7.0]
  def change
    create_table :notifications do |t|
      t.string :content
      t.string :notification_type
      t.boolean :read
      t.string :receiver

      t.timestamps
    end
  end
end
