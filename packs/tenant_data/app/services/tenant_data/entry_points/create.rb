module TenantData
  module EntryPoints
    class Create
      include SharedLogic::Callable

      def initialize(params = {})
        @params = permitted_params(params)
      end

      def call
        TenantData::EntryPoint.create(@params)
      end

      private

      def permitted_params(params)
        params.slice(:serial_nr, :lat, :long)
      end
    end
  end
end
