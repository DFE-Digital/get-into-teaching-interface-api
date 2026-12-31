require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeaching::Resources::MailingListResource do
  let(:client) { CRM::Adapters::GetIntoTeaching::Client.new(api_token: "test-api-key") }
  subject(:resource) { described_class.new(client) }

  describe "#create_member", vcr: { cassette_name: "CRM_Adapters_GetIntoTeaching_Client/mailing_list/members" } do
    let(:body) do
      {
        email: "johndoe@example.com",
        firstName: "John",
        lastName: "Doe",
        acceptedPolicyId: "4872c8ed-0229-f111-8342-7c1e5285e3ab",
        considerationJourneyStageId: 222750000,
        preferredTeachingSubjectId: "b02655a1-2afa-e811-a981-000d3a276620",
        addressPostcode: "BN1 1AA",
        graduationYear: 2028,
        degreeStatusId: 222750000,
        candidateId: "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
      }
    end

    it "returns a DegreeResource" do
      result = resource.create_member(body)
      expect(result).to be_a(CRM::Resources::TeacherTrainingAdviser::DegreeResource)
      expect(result.degree_status_id).to eq(222750003)
    end
  end

  describe "#exchange_access_token" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.exchange_access_token("abc123", {}) }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#find_member" do
    let(:base_url) { ENV.fetch("GET_INTO_TEACHING_BASE_URL") }
    let(:params) { { "email" => "johndoe@example.com", "dateOfBirth" => "2000-01-01" } }

    context "when the member exists" do
      let(:body) do
        {
          candidateId: "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
          qualificationId: nil,
          preferredTeachingSubjectId: "b02655a1-2afa-e811-a981-000d3a276620",
          acceptedPolicyId: nil,
          considerationJourneyStageId: 222750000,
          email: "johndoe@example.com",
          firstName: "John",
          lastName: "Doe",
          addressPostcode: "BN1 1AA",
          graduationYear: nil,
          degreeStatusId: 222750000,
          welcomeGuideVariant: nil,
          situation: 222750000,
          citizenship: nil,
          visaStatus: nil,
          location: nil,
          channelId: nil,
          creationChannelSourceId: nil,
          creationChannelServiceId: nil,
          creationChannelActivityId: nil,
          alreadySubscribedToEvents: false,
          alreadySubscribedToMailingList: true,
          alreadySubscribedToTeacherTrainingAdviser: false,
        }
      end

      before do
        stub_request(:get, "#{base_url}/api/mailing_list/members").with(query: params).to_return(
          status: 200,
          body: body.to_json,
          headers: { "Content-Type" => "application/json" },
        )
      end

      it "sends the params as a query string and returns a MemberResource" do
        result = resource.find_member(**params.symbolize_keys)

        expect(result).to be_a(CRM::Resources::MailingList::MemberResource)
        expect(result.candidate_id).to eq("d85a2f0b-290f-4931-98e2-e7d817ac38f3")
        expect(result.email).to eq("johndoe@example.com")
        expect(result.situation).to eq(222750000)
        expect(result.already_subscribed_to_mailing_list).to be(true)
        expect(a_request(:get, "#{base_url}/api/mailing_list/members").with(query: params)).to have_been_made.once
      end
    end

    context "when the member does not exist" do
      let(:errors) { [ { "error" => "NotFound", "message" => "Candidate not found" } ] }

      before do
        stub_request(:get, "#{base_url}/api/mailing_list/members").with(query: params).to_return(
          status: 404,
          body: { errors: }.to_json,
          headers: { "Content-Type" => "application/json" },
        )
      end

      it "raises NotFoundError carrying the upstream errors" do
        expect { resource.find_member(**params.symbolize_keys) }
          .to raise_error(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError) { |error| expect(error.errors).to eq(errors) }
      end
    end
  end
end
