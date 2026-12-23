module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module Qualification
            class DegreeStatusesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/qualification/degree_status", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::Qualification::DegreeStatusResource)
              end
            end
          end
        end
      end
    end
  end
end
