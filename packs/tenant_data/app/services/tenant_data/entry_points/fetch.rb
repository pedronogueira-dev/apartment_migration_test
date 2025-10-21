module TenantData
  module EntryPoints
    class Fetch
      include SharedLogic::Callable

      def initialize(filters = {})
        @filters = permitted_filters(filters)
      end

      def call
        TenantData::EntryPoint.find_by(@filters)
      end

      private

      def permitted_filters(filters)
        filters.slice(EntryPoint.column_names.map(&:to_sym))
      end
    end
  end
end
