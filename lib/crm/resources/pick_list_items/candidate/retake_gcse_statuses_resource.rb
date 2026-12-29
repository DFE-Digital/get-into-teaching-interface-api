module CRM
  module Resources
    module PickListItems
      module Candidate
        class RetakeGcseStatusesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::RetakeGcseStatusResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
