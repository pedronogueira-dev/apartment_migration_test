# frozen_string_literal: true

require "rails/generators/base"
require "rails/generators/migration"
require "rails/generators/active_record"
module TenantData
  module Generators
    module Install
      class MigrationsGenerator < Rails::Generators::Base
        include Rails::Generators::Migration
        source_root TenantData::Engine.root.join("db", "migrate").to_s

        def self.next_migration_number(dirname)
          ActiveRecord::Generators::Base.next_migration_number(dirname)
        end

        def tenant_data
          templates = Dir[TenantData::Engine.root.join("db/migrate/*.rb")].sort
          destination = Rails.root.join("db", "tenant_data")
          FileUtils.mkdir_p(destination) unless File.exist?(destination)

          templates.each do |template|
            name = template.split("/").last.gsub(/^\d+_/, "")

            migration_template template, "#{destination}/#{name}", skip: true
          end
        end
      end
    end
  end
end
