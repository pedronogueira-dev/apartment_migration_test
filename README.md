# ENGINES
INSTALL MIGRATIONS:
rails tenant_data:install:migrations
rails iot_data:install:migrations

# SCHEMA EXAMPLES + ENGINES
rails db:drop:_unsafe db:create db:schema:dump db:migrate db:seed
rails s

# MULTIDB EXAMPLES
USE_MULTI_DB="1" rails db:drop:_unsafe db:create db:schema:dump db:migrate db:seed
USE_MULTI_DB="1" rails s