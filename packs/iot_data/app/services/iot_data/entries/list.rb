module IotData
  module Entries
    class List
      include SharedLogic::Callable

      def initialize(filters: {})
        @filters = permitted_filters(filters)
      end

      def call
        IotData::Entry.where(@filters)
      end

      private

      def permitted_filters(filters)
        filters.slice(Entry.column_names.map(&:to_sym))
      end
    end
  end
end
