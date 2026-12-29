class CreateBusinesses < ActiveRecord::Migration[8.1]
  def change
    create_table :businesses do |t|
      t.string :name
      t.string :entity_type
      t.string :jurisdiction

      t.timestamps
    end
  end
end
