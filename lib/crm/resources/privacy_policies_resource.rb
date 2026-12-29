module CRM
  module Resources
    class PrivacyPoliciesResource
      # @return [CRM::Resources::PrivacyPolicyResource]
      def find(*)
        raise CRM::UnsupportedResourceError
      end
    end
  end
end
