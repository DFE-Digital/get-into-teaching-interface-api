module CRM
  module Resources
    module PickListItems
      module Candidate
        class ConsiderationJourneyStagesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::ConsiderationJourneyStageResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
