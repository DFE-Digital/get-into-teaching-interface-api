module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module PastTeachingPosition
            class EducationPhasesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/past_teaching_position/education_phases", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::PastTeachingPosition::EducationPhaseResource)
              end
            end
          end
        end
      end
    end
  end
end
