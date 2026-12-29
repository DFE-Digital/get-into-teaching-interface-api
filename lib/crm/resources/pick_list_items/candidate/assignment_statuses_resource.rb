module CRM
  module Resources
    module PickListItems
      module Candidate
        class AssignmentStatusesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::AssignmentStatusResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
