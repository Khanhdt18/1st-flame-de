class DropLastUpdateFromConversations < ActiveRecord::Migration[7.0]
  def change
    remove_column :conversations, :last_update
  end
end
