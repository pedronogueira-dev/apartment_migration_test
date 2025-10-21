module TenantData
  module EntryPoints
    class Update
      include SharedLogic::Callable

      def initialize(filters:, params: {})
        @filters = filters
        @params = permitted_params(params)
      end

      def call
        TenantData::EntryPoint.find_by(@filters).update(@params)
      end

      private

      def permitted_filters(filters)
        filters.slice(EntryPoint.column_names.map(&:to_sym))
      end

      def permitted_params(params)
        params.slice(:lat, :long)
      end
    end
  end
end
