module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module Qualification
            class TypesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/qualification/types", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::Qualification::TypeResource)
              end
            end
          end
        end
      end
    end
  end
end
