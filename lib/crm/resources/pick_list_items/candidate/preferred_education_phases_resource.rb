module CRM
  module Resources
    module PickListItems
      module Candidate
        class PreferredEducationPhasesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::PreferredEducationPhaseResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
