module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        class OperationResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
          def health_check
            response = get_request("/api/operations/crm_health_check")
            response_to_type(response, type: CRM::Resources::Operations::HealthCheckResource)
          end
        end
      end
    end
  end
end
