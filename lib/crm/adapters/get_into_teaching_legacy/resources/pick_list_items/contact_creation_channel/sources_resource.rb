module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module ContactCreationChannel
            class SourcesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/contact_creation_channel/sources", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::ContactCreationChannel::SourceResource)
              end
            end
          end
        end
      end
    end
  end
end
