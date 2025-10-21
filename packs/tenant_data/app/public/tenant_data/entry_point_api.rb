# frozen_string_literal: true

module TenantData
  module EntryPointApi
    module_function

    # READ
    def list(filters: {})
      ::TenantData::EntryPoints::List.call(filters:)
    end

    def fetch(id:)
      ::TenantData::EntryPoints::Fetch.call(id:)
    end

    # WRITE
    def create(attrs:)
      ::TenantData::EntryPoints::Create.call(attrs:)
    end

    def update(id:, attrs:)
      ::TenantData::EntryPoints::Update.call(id:, attrs:)
    end

    def destroy(id:)
      ::TenantData::EntryPoints::Destroy.call(id:)
    end
  end
end
