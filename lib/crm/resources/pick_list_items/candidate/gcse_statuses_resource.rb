module CRM
  module Resources
    module PickListItems
      module Candidate
        class GcseStatusesResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::GcseStatusResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
