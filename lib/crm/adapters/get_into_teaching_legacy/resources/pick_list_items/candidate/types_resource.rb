module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module Candidate
            class TypesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/candidate/types", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::Candidate::TypeResource)
              end
            end
          end
        end
      end
    end
  end
end
