class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :role
      t.string :full_name
      t.string :phone_number
      t.string :email
      t.decimal :wallet_balance
      t.string :status

      t.timestamps
    end
  end
end
