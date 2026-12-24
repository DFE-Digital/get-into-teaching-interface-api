module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module LookUpItems
          class TeachingSubjectsResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
            def all(**params)
              response = get_request("/api/lookup_items/teaching_subjects", params: params)
              response_to_collection(response, type: CRM::Resources::LookUpItems::TeachingSubjectResource)
            end
          end
        end
      end
    end
  end
end
