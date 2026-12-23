module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module TeachingEvent
            class StatusesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/teaching_event/status", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::TeachingEvent::StatusResource)
              end
            end
          end
        end
      end
    end
  end
end
