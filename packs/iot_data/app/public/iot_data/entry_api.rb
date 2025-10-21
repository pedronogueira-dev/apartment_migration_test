# frozen_string_literal: true

module IotData
  module EntryApi
    module_function

    # READ
    def list(filters: {})
      ::IotData::Entries::List.call(filters:)
    end

    def fetch(id:)
      ::IotData::Entries::Fetch.call(id:)
    end

    # WRITE
    def create(attrs:)
      ::IotData::Entries::Create.call(attrs:)
    end

    def update(id:, attrs:)
      ::IotData::Entries::Update.call(id:, attrs:)
    end

    def destroy(id:)
      ::IotData::Entries::Destroy.call(id:)
    end
  end
end
