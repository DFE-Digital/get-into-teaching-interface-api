module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        module PickListItems
          class ServiceSubscriptionResource < CRM::Resources::PickListItems::ServiceSubscriptionResource
            def initialize(client)
              @client = client
            end

            def types = ServiceSubscription::TypesResource.new(@client)
          end
        end
      end
    end
  end
end
