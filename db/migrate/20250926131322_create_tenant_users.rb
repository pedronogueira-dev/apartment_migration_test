class CreateTenantUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :tenant_users do |t|
      t.references :tenant, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
