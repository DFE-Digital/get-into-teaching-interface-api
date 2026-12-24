module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module TeachingEvent
            class AccessibilityItemsResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/teaching_event/accessibility_items", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::TeachingEvent::AccessibilityItemResource)
              end
            end
          end
        end
      end
    end
  end
end
