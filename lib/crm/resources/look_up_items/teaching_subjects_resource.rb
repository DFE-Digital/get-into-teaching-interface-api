module CRM
  module Resources
    module LookUpItems
      class TeachingSubjectsResource
        # @return [Array<CRM::Resources::LookUpItems::TeachingSubject>]
        def all(*) = raise CRM::UnsupportedResourceError
      end
    end
  end
end
