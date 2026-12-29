module CRM
  module Resources
    module PickListItems
      module Candidate
        class ChannelsResource
          # @return [Array<CRM::Resources::PickListItems::Candidate::ChannelResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
