module CRM
  module Resources
    module PickListItems
      module TeachingEvent
        class RegionsResource
          # @return [Array<CRM::Resources::PickListItems::TeachingEvent::RegionResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
