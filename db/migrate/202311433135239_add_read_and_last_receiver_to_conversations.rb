class AddReadAndLastReceiverToConversations < ActiveRecord::Migration[7.0]
  def change
    add_column :conversations, :read, :boolean
    add_column :conversations, :last_receiver, :string
  end
end
