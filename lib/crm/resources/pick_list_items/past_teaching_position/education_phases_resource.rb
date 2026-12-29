module CRM
  module Resources
    module PickListItems
      module PastTeachingPosition
        class EducationPhasesResource
          # @return [Array<CRM::Resources::PickListItems::PastTeachingPosition::EducationPhaseResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
