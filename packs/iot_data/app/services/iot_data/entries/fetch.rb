module IotData
  module Entries
    class Fetch
      include SharedLogic::Callable

      def initialize(filters = {})
        @filters = permitted_filters(filters)
      end

      def call
        IotData::Entry.find_by(@filters)
      end

      private

      def permitted_filters(filters)
        filters.slice(Entry.column_names.map(&:to_sym))
      end
    end
  end
end
