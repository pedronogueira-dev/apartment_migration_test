require "tenant_data/version"
require "tenant_data/engine"

module TenantData
  # Your code goes here...
  class TasksRailtie < Rails::Railtie
    rake_tasks do
      if Rake::Task.task_defined?("tenant_data:install:migrations")
        Rake::Task["tenant_data:install:migrations"].clear
      end
      path = File.expand_path(__dir__)
      Dir.glob("#{path}/tasks/*.rake").each { |f| load f }

      namespace :tenant_data do
        desc "Install TenantData migrations"
        namespace :install do
          task migrations: :environment do
            require "rails/generators"
            require_dependency "tenant_data/generators/install/migrations_generator"
            Rails::Generators.invoke("tenant_data:install:migrations")
            exit
          end
        end
      end
    end
  end
end
