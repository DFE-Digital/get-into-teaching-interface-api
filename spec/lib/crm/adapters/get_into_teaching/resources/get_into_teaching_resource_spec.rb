require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeaching::Resources::GetIntoTeachingResource do
  let(:client) { CRM::Adapters::GetIntoTeaching::Client.new(api_token: "test-api-key") }

  subject(:resource) { described_class.new(client) }

  describe "#create_callback", vcr: { cassette_name: "CRM_Adapters_GetIntoTeaching_Client/get_into_teaching/create_callback" } do
    let(:body) do
      {
        email: "johndoe@example.com",
        first_name: "John",
        last_name: "Doe",
        address_telephone: "07735 111111",
        phone_call_scheduled_at: "2026-06-16T14:00:00Z",
        talking_points: "I would like to discuss teaching as a career.",
        accepted_policy_id: "4872c8ed-0229-f111-8342-7c1e5285e3ab",
        candidate_id: "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
      }
    end

    it "returns a Faraday response with no content" do
      response = resource.create_callback(body)
      expect(response).to be_a(Faraday::Response)
      expect(response.status).to eq(204)
      expect(response.body).to be_empty
    end
  end

  describe "#matchback", vcr: { cassette_name: "CRM_Adapters_GetIntoTeaching_Client/get_into_teaching/matchback" } do
    let(:body) do
      {
        email: "johndoe@example.com",
        first_name: "John",
        last_name: "Doe",
        date_of_birth: "1990-01-01",
      }
    end

    it "returns a CandidateResource" do
      result = resource.matchback(body)
      expect(result).to be_a(CRM::Resources::GetIntoTeaching::CandidateResource)
      expect(result.candidate_id).to be_present
      expect(result.email).to eq("johndoe@example.com")
      expect(result.first_name).to eq("John")
      expect(result.last_name).to eq("Doe")
    end
  end

  describe "#exchange_access_token", vcr: { cassette_name: "CRM_Adapters_GetIntoTeaching_Client/get_into_teaching/exchange_access_token" } do
    let(:token) { "abc123" }
    let(:body) do
      {
        email: "johndoe@example.com",
        first_name: "John",
        last_name: "Doe",
        date_of_birth: "1990-01-01",
      }
    end

    it "returns a CandidateResource" do
      result = resource.exchange_access_token(token, body)
      expect(result).to be_a(CRM::Resources::GetIntoTeaching::CandidateResource)
      expect(result.candidate_id).to be_present
      expect(result.email).to be_present
    end
  end

  describe "#find_candidate" do
    let(:base_url) { ENV.fetch("GET_INTO_TEACHING_BASE_URL") }
    let(:params) { { "email" => "johndoe@example.com", "dateOfBirth" => "2000-01-01" } }

    context "when the candidate exists" do
      let(:body) do
        {
          candidateId: "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
          acceptedPolicyId: nil,
          email: "johndoe@example.com",
          firstName: "John",
          lastName: "Doe",
          addressTelephone: "07735 111111",
          phoneCallScheduledAt: nil,
          talkingPoints: nil,
          creationChannelSourceId: nil,
          creationChannelServiceId: nil,
          creationChannelActivityId: nil,
          defaultContactCreationChannel: 222750043,
          defaultCreationChannelSourceId: 222750003,
          defaultCreationChannelServiceId: 222750007,
          defaultCreationChannelActivityId: nil,
        }
      end

      before do
        stub_request(:get, "#{base_url}/api/get_into_teaching/callbacks").with(query: params).to_return(
          status: 200,
          body: body.to_json,
          headers: { "Content-Type" => "application/json" },
        )
      end

      it "sends the params as a query string and returns a CandidateResource" do
        result = resource.find_candidate(**params.symbolize_keys)

        expect(result).to be_a(CRM::Resources::GetIntoTeaching::CandidateResource)
        expect(result.candidate_id).to eq("d85a2f0b-290f-4931-98e2-e7d817ac38f3")
        expect(result.address_telephone).to eq("07735 111111")
        expect(result.default_contact_creation_channel).to eq(222750043)
        expect(a_request(:get, "#{base_url}/api/get_into_teaching/callbacks").with(query: params)).to have_been_made.once
      end
    end

    context "when the candidate does not exist" do
      let(:errors) { [ { "error" => "NotFound", "message" => "Candidate not found" } ] }

      before do
        stub_request(:get, "#{base_url}/api/get_into_teaching/callbacks").with(query: params).to_return(
          status: 404,
          body: { errors: }.to_json,
          headers: { "Content-Type" => "application/json" },
        )
      end

      it "raises NotFoundError carrying the upstream errors" do
        expect { resource.find_candidate(**params.symbolize_keys) }
          .to raise_error(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError) { |error| expect(error.errors).to eq(errors) }
      end
    end
  end
end
