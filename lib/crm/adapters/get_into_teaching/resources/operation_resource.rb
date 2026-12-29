module CRM
  module Adapters
    module GetIntoTeaching
      module Resources
        class OperationResource < CRM::Adapters::GetIntoTeaching::Resource
          def health_check
            get_request("/api/operations/crm_health_check")
            {}
          end
        end
      end
    end
  end
end
