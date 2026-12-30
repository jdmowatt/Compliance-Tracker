class AddUserToBusinesses < ActiveRecord::Migration[8.1]
  def change
    add_reference :businesses, :user, foreign_key: true, null: true
  end
end
