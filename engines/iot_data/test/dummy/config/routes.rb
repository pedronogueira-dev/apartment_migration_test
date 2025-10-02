Rails.application.routes.draw do
  mount IotData::Engine => "/iot_data"
end
