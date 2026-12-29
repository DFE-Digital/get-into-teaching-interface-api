module CRM
  module Resources
    module PickListItems
      module Candidate
        class InitialTeacherTrainingYearsResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::InitialTeacherTrainingYearResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
