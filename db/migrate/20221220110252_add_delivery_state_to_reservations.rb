class AddDeliveryStateToReservations < ActiveRecord::Migration[7.0]
  def change
    add_column :reservations, :delivery_state, :string
  end
end
