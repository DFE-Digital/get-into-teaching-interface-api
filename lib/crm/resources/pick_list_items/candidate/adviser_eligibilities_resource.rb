module CRM
  module Resources
    module PickListItems
      module Candidate
        class AdviserEligibilitiesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::AdviserEligibilityResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
