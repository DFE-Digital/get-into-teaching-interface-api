module CRM
  module Resources
    module PickListItems
      module TeachingEvent
        class TypesResource
          # @return [Array<CRM::Resources::PickListItems::TeachingEvent::TypeResource]
          def all(*)
            raise CRM::UnsupportedResourceError
          end
        end
      end
    end
  end
end
