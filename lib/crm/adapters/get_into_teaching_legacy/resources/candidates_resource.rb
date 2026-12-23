module CRM
  module Adapters
    module GetIntoTeachingLegacy
      module Resources
        class CandidatesResource < CRM::Adapters::GetIntoTeachingLegacy::Resource
          def create_access_token(body)
            post_request("/api/candidates/access_tokens", body:)
          end
        end
      end
    end
  end
end
