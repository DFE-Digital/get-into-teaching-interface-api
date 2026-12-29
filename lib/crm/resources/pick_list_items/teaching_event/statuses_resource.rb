module CRM
  module Resources
    module PickListItems
      module TeachingEvent
        class StatusesResource
          # @return [Array<CRM::Resources::PickListItems::TeachingEvent::StatusResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
