module CRM
  module Resources
    module PickListItems
      module Qualification
        class UkDegreeGradesResource
          # @return [Array<CRM::Resources::PickListItems::Qualification::UkDegreeGradeResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
