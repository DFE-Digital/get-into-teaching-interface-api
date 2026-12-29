module CRM
  module Resources
    module PickListItems
      module Candidate
        class VisaStatusesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::VisaStatusResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
