module CRM
  module Resources
    class SchoolsExperienceResource
      def all(*)
        raise CRM::UnsupportedResourceError
      end

      def find(*)
        raise CRM::UnsupportedResourceError
      end
    end
  end
end
