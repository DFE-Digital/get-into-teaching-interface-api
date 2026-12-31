module CRM
  module Adapters
    module GetIntoTeaching
      module Resources
        class MailingListResource < CRM::Adapters::GetIntoTeaching::Resource
          def create_member(body)
            response = post_request("/api/mailing_list/members", body:)
            response_to_type(response, type: CRM::Resources::TeacherTrainingAdviser::DegreeResource)
          end

          def find_member(**params)
            response = get_request("/api/mailing_list/members", params:)
            response_to_type(response, type: CRM::Resources::MailingList::MemberResource)
          end
        end
      end
    end
  end
end
