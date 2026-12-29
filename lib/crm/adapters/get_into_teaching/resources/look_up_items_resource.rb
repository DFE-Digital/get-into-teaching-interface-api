module CRM
  module Adapters
    module GetIntoTeaching
      module Resources
        class LookUpItemsResource < CRM::Resources::LookUpItemsResource
          def initialize(client)
            @client = client
          end

          def degree_countries = LookUpItems::DegreeCountriesResource.new(@client)

          def teaching_subjects = LookUpItems::TeachingSubjectsResource.new(@client)
        end
      end
    end
  end
end
