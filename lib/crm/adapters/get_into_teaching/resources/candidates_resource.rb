module CRM
  module Adapters
    module GetIntoTeaching
      module Resources
        class CandidatesResource < CRM::Adapters::GetIntoTeaching::Resource
          def find(**params)
            get_request("/api/candidates", params:)
          end
        end
      end
    end
  end
end
