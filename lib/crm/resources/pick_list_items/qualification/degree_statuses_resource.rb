module CRM
  module Resources
    module PickListItems
      module Qualification
        class DegreeStatusesResource
          # @return [Array<CRM::Resources::PickListItems::Qualification::DegreeStatusResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
