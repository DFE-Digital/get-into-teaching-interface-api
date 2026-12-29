module CRM
  module Resources
    class CallbackBookingQuotasResource
      # @return [Array<CRM::Resources::CallbackBookingQuotaResource]
      def all(*)
        raise CRM::UnsupportedResourceError
      end
    end
  end
end
