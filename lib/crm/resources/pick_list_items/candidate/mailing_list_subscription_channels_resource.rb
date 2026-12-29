module CRM
  module Resources
    module PickListItems
      module Candidate
        class MailingListSubscriptionChannelsResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::MailingListSubscriptionChannelResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
