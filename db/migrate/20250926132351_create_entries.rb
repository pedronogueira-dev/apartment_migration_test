class CreateEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :entries do |t|
      t.decimal :value
      t.timestamp :recorded_at
      t.references :entry_type, null: false, index: true
      t.references :entry_point, null: false, foreign_key: true

      t.timestamps
    end
  end
end
