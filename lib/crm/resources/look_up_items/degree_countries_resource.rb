module CRM
  module Resources
    module LookUpItems
      class DegreeCountriesResource
        # @return [Array<CRM::Resources::LookUpItems::DegreeCountryResource>]
        def all(*)
          raise CRM::UnsupportedResourceError
        end
      end
    end
  end
end
