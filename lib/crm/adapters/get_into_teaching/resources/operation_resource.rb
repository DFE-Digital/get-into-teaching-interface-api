module CRM
  module Adapters
    module GetIntoTeaching
      module Resources
        class OperationResource < CRM::Adapters::GetIntoTeaching::Resource
          def health_check
            get_request("/api/operations/crm_health_check")
            {}
          end

          def crm_diagnostics
            response = get_request("/api/operations/crm_diagnostics")
            response_to_type(response, type: CRM::Resources::Operations::CRMDiagnosticsResource)
          end
        end
      end
    end
  end
end
