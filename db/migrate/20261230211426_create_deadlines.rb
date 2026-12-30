class CreateDeadlines < ActiveRecord::Migration[8.1]
  def change
    create_table :deadlines do |t|
      t.string :title
      t.date :due_on
      t.boolean :completed, default: false, null: false
      t.references :business, null: false, foreign_key: true

      t.timestamps
    end
  end
end
