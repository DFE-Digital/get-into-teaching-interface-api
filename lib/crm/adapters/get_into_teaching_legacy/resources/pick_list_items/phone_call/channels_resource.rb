module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          module PhoneCall
            class ChannelsResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
              def all(**params)
                response = get_request("/api/pick_list_items/phone_call/channels", params: params)
                response_to_collection(response, type: CRM::Resources::PickListItems::PhoneCall::ChannelResource)
              end
            end
          end
        end
      end
    end
  end
end
