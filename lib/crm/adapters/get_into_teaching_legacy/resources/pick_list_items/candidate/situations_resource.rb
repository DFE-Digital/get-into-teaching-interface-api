module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module Candidate
            class SituationsResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/candidate/situations", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::Candidate::SituationResource)
              end
            end
          end
        end
      end
    end
  end
end
