module CRM
  module Resources
    module PickListItems
      module TeachingEvent
        class RegistrationChannelsResource
          # @return [Array<CRM::Resources::PickListItems::TeachingEvent::RegistrationChannelResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
