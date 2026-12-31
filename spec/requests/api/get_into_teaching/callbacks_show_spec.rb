require "rails_helper"

RSpec.describe "GET /api/get_into_teaching/callbacks", type: :request do
  include APIHelper

  let(:get_into_teaching_resource) { double }
  let(:query) { { email: "johndoe@example.com", date_of_birth: "2000-01-01", first_name: "John", last_name: "Doe", reference: "ABC123" } }
  let(:candidate) do
    CRM::Resources::GetIntoTeaching::CandidateResource.new(
      candidate_id: "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
      accepted_policy_id: nil,
      email: "johndoe@example.com",
      first_name: "John",
      last_name: "Doe",
      address_telephone: "07735 111111",
      phone_call_scheduled_at: nil,
      talking_points: nil,
      creation_channel_source_id: nil,
      creation_channel_service_id: nil,
      creation_channel_activity_id: nil,
      default_contact_creation_channel: 222750043,
      default_creation_channel_source_id: 222750003,
      default_creation_channel_service_id: 222750007,
      default_creation_channel_activity_id: nil,
    )
  end

  before do
    allow(get_into_teaching_resource).to receive(:find_candidate).and_return(candidate)
    allow(CRM::Client).to receive(:new).and_return(instance_double(CRM::Client, get_into_teaching: get_into_teaching_resource))
  end

  context "when the candidate exists" do
    it "returns 200 with the candidate" do
      get(api_get_into_teaching_show_callbacks_path(query), headers:)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "candidate_id" => "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
        "email" => "johndoe@example.com",
        "first_name" => "John",
        "last_name" => "Doe",
        "address_telephone" => "07735 111111",
        "default_contact_creation_channel" => 222750043,
      )
    end

    it "forwards the search params to the CRM as camelCase" do
      get(api_get_into_teaching_show_callbacks_path(query), headers:)

      expect(get_into_teaching_resource).to have_received(:find_candidate).with(
        "email" => "johndoe@example.com",
        "dateOfBirth" => "2000-01-01",
        "firstName" => "John",
        "lastName" => "Doe",
        "reference" => "ABC123",
      )
    end

    it "does not forward unpermitted params" do
      get(api_get_into_teaching_show_callbacks_path(email: "johndoe@example.com", foo: "bar"), headers:)

      expect(get_into_teaching_resource).to have_received(:find_candidate).with("email" => "johndoe@example.com")
    end
  end

  context "when the upstream API returns a 404" do
    let(:errors) { [ { "error" => "NotFound", "message" => "Candidate not found" } ] }

    before do
      allow(get_into_teaching_resource).to receive(:find_candidate)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError.new("not found", errors:))
    end

    it "returns 404 with the upstream errors" do
      get(api_get_into_teaching_show_callbacks_path(query), headers:)

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body).to eq("errors" => errors)
    end
  end

  context "when the upstream API returns a 400" do
    before do
      allow(get_into_teaching_resource).to receive(:find_candidate).and_raise(
        CRM::Adapters::GetIntoTeaching::Resource::BadRequestError.new([
          CRM::Adapters::GetIntoTeaching::Resource::ErrorObjects.new(attribute: "date_of_birth", message: "dateOfBirth is required."),
        ]),
      )
    end

    it "returns 400 with readable errors" do
      get(api_get_into_teaching_show_callbacks_path(email: "johndoe@example.com"), headers:)

      expect(response).to have_http_status(:bad_request)
      expect(response.parsed_body["errors"]).to contain_exactly(
        "error" => "BadRequest",
        "message" => "dateOfBirth is required.",
        "attribute" => "date_of_birth",
      )
    end
  end

  context "when the upstream API fails" do
    before do
      allow(get_into_teaching_resource).to receive(:find_candidate)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::Error)
    end

    it "returns 503 Service Unavailable" do
      get(api_get_into_teaching_show_callbacks_path(query), headers:)

      expect(response).to have_http_status(:service_unavailable)
    end
  end

  context "without an API token" do
    it "returns 401 Unauthorized" do
      get(api_get_into_teaching_show_callbacks_path(query))

      expect(response).to have_http_status(:unauthorized)
    end
  end

  context "when the legacy adapter is active" do
    before { allow(CRM::Client).to receive(:new).and_call_original }

    it "returns 501 Not Implemented" do
      get(api_get_into_teaching_show_callbacks_path(query), headers:)

      expect(response).to have_http_status(:not_implemented)
      expect(response.parsed_body["errors"]).to contain_exactly(
        "error" => "NotImplemented",
        "message" => "CRM::Adapters::GetIntoTeachingLegacy::Resources::GetIntoTeachingResource does not support #find_candidate",
      )
    end
  end

  context "when the current adapter is active" do
    let(:base_url) { ENV.fetch("GET_INTO_TEACHING_BASE_URL") }
    let(:upstream_query) { { email: "johndoe@example.com", dateOfBirth: "2000-01-01" } }

    before do
      create(:feature, :active)
      allow(CRM::AccessToken).to receive(:fetch).and_return("crm-token")
      allow(CRM::Client).to receive(:new).and_call_original
      stub_request(:get, "#{base_url}/api/get_into_teaching/callbacks").with(query: upstream_query).to_return(
        status: 200,
        body: candidate.to_h.transform_keys { |key| key.to_s.camelize(:lower) }.to_json,
        headers: { "Content-Type" => "application/json" },
      )
    end

    it "calls the upstream callbacks endpoint and returns the candidate" do
      get(api_get_into_teaching_show_callbacks_path(email: "johndoe@example.com", date_of_birth: "2000-01-01"), headers:)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include("candidate_id" => "d85a2f0b-290f-4931-98e2-e7d817ac38f3")
      expect(a_request(:get, "#{base_url}/api/get_into_teaching/callbacks").with(query: upstream_query)).to have_been_made
    end
  end
end
