require "iot_data/version"
require "iot_data/engine"

module IotData
  # Your code goes here...
  class TasksRailtie < Rails::Railtie
    rake_tasks do
      if Rake::Task.task_defined?("iot_data:install:migrations")
        Rake::Task["iot_data:install:migrations"].clear
      end

      path = File.expand_path(__dir__)
      Dir.glob("#{path}/tasks/*.rake").each { |f| load f }

      namespace :iot_data do
        desc "Install IotData migrations"
        namespace :install do
          task migrations: :environment do
            require "rails/generators"
            require_dependency "iot_data/generators/install/migrations_generator"
            Rails::Generators.invoke("iot_data:install:migrations")
          end
        end
      end
    end
  end
end
