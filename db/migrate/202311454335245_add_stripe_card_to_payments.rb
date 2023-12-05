class AddStripeCardToPayments < ActiveRecord::Migration[7.0]
  def change
    add_column :payments, :stripe_card_id, :string
    add_column :payments, :stripe_customer_id, :string
    rename_column :payments, :stripe_id, :stripe_charge_id
  end
end
