class CreateEntryTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :entry_types do |t|
      t.string :key
      t.string :name

      t.timestamps
    end
  end
end
