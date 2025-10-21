module TenantData
  module EntryPoints
    class List
      include SharedLogic::Callable

      def initialize(filters: {})
        @filters = permitted_filters(filters)
      end

      def call
        debugger
        TenantData::EntryPoint.where(@filters)
      end

      private

      def permitted_filters(filters)
        debugger
        filters.slice(TenantData::EntryPoint.column_names.map(&:to_sym))
      end
    end
  end
end
