module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module TeachingEvent
            class TypesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/teaching_event/types", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::TeachingEvent::TypeResource)
              end
            end
          end
        end
      end
    end
  end
end
