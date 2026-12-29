module CRM
  module Resources
    module PickListItems
      module Candidate
        class EventSubscriptionChannelsResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::EventSubscriptionChannelResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
