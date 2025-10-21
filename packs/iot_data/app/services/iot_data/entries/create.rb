module IotData
  module Entries
    class Create
      include SharedLogic::Callable

      def initialize(params: {})
        @params = permitted_params(params)
      end

      def call
        IotData::Entry.create(@params)
      end

      private

      def permitted_params(params)
        params.slice(
          :value,
          :recorded_at,
          :entry_type,
          :entry_point
        )
      end
    end
  end
end
