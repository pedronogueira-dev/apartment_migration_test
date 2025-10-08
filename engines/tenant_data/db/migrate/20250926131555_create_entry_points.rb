class CreateEntryPoints < ActiveRecord::Migration[8.0]
  def change
    create_table :entry_points do |t|
      t.string :serial_nr
      t.decimal :lat
      t.decimal :long

      t.timestamps
    end
  end
end
