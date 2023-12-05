class AddQuantityToPayments < ActiveRecord::Migration[7.0]
  def change
    add_column :payments, :quantity, :integer
  end
end
