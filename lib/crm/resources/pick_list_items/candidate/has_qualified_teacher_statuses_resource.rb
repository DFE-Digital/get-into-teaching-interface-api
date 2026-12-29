module CRM
  module Resources
    module PickListItems
      module Candidate
        class HasQualifiedTeacherStatusesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::HasQualifiedTeacherStatusResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
