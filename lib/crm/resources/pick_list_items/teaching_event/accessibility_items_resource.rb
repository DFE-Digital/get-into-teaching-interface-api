module CRM
  module Resources
    module PickListItems
      module TeachingEvent
        class AccessibilityItemsResource
          # @return [Array<CRM::Resources::PickListItems::TeachingEvent::AccessibilityItemResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
