Rails.application.routes.draw do
  mount TenantData::Engine => "/tenant_data"
end
