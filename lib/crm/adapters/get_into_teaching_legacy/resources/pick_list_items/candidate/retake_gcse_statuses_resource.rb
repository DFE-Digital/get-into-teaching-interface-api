module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module Candidate
            class RetakeGcseStatusesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/candidate/retake_gcse_status", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::Candidate::RetakeGcseStatusResource)
              end
            end
          end
        end
      end
    end
  end
end
