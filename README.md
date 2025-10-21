# ENGINES
INSTALL MIGRATIONS:
rails tenant_data:install:migrations
rails iot_data:install:migrations

# MULTIDB EXAMPLES
rails db:drop:_unsafe db:create db:schema:dump db:migrate db:seed
rails s