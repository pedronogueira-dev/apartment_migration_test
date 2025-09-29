json.extract! tenant_user, :id, :tenant_id, :user_id, :created_at, :updated_at
json.url tenant_user_url(tenant_user, format: :json)
