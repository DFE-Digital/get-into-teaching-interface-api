module CRM
  module Resources
    module PickListItems
      module Candidate
        class AdviserRequirementsResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::AdviserRequirementResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
