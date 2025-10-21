module IotData
  module Entries
    class Update
      include SharedLogic::Callable

      def initialize(filters:, params: {})
        @filters = filters
        @params = permitted_params(params)
      end

      def call
        IotData::Entry.find_by(@filters).update(@params)
      end

      private

      def permitted_filters(filters)
        filters.slice(Entry.column_names.map(&:to_sym))
      end

      def permitted_params(params)
        params.slice(:value, :recorded_at)
      end
    end
  end
end
