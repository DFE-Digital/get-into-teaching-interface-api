require "rails_helper"

RSpec.describe "GET /api/mailing_list/members", type: :request do
  include APIHelper

  let(:mailing_list_resource) { double }
  let(:query) { { email: "johndoe@example.com", date_of_birth: "2000-01-01", first_name: "John", last_name: "Doe", reference: "ABC123" } }
  let(:member) do
    CRM::Resources::MailingList::MemberResource.new(
      candidate_id: "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
      qualification_id: "13da3277-c8ba-4b64-a79e-b0a3960c26be",
      preferred_teaching_subject_id: "b02655a1-2afa-e811-a981-000d3a276620",
      accepted_policy_id: nil,
      consideration_journey_stage_id: 222750000,
      email: "johndoe@example.com",
      first_name: "John",
      last_name: "Doe",
      address_postcode: "BN1 1AA",
      graduation_year: nil,
      degree_status_id: 222750000,
      welcome_guide_variant: nil,
      situation: 222750000,
      citizenship: nil,
      visa_status: nil,
      location: nil,
      channel_id: nil,
      creation_channel_source_id: nil,
      creation_channel_service_id: nil,
      creation_channel_activity_id: nil,
      already_subscribed_to_events: false,
      already_subscribed_to_mailing_list: true,
      already_subscribed_to_teacher_training_adviser: false,
    )
  end

  before do
    allow(mailing_list_resource).to receive(:find_member).and_return(member)
    allow(CRM::Client).to receive(:new).and_return(instance_double(CRM::Client, mailing_list: mailing_list_resource))
  end

  context "when the member exists" do
    it "returns 200 with the member" do
      get(api_mailing_list_show_members_path(query), headers:)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "candidate_id" => "d85a2f0b-290f-4931-98e2-e7d817ac38f3",
        "email" => "johndoe@example.com",
        "situation" => 222750000,
        "already_subscribed_to_mailing_list" => true,
      )
    end

    it "forwards the search params to the CRM as camelCase" do
      get(api_mailing_list_show_members_path(query), headers:)

      expect(mailing_list_resource).to have_received(:find_member).with(
        "email" => "johndoe@example.com",
        "dateOfBirth" => "2000-01-01",
        "firstName" => "John",
        "lastName" => "Doe",
        "reference" => "ABC123",
      )
    end

    it "does not forward unpermitted params" do
      get(api_mailing_list_show_members_path(email: "johndoe@example.com", foo: "bar"), headers:)

      expect(mailing_list_resource).to have_received(:find_member).with("email" => "johndoe@example.com")
    end
  end

  context "when the upstream API returns a 404" do
    let(:errors) { [ { "error" => "NotFound", "message" => "Candidate not found" } ] }

    before do
      allow(mailing_list_resource).to receive(:find_member)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError.new("not found", errors:))
    end

    it "returns 404 with the upstream errors" do
      get(api_mailing_list_show_members_path(query), headers:)

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body).to eq("errors" => errors)
    end
  end

  context "when the upstream API returns a 400" do
    before do
      allow(mailing_list_resource).to receive(:find_member).and_raise(
        CRM::Adapters::GetIntoTeaching::Resource::BadRequestError.new([
          CRM::Adapters::GetIntoTeaching::Resource::ErrorObjects.new(attribute: "email", message: "email is required."),
        ]),
      )
    end

    it "returns 400 with readable errors" do
      get(api_mailing_list_show_members_path, headers:)

      expect(response).to have_http_status(:bad_request)
      expect(response.parsed_body["errors"]).to contain_exactly(
        "error" => "BadRequest",
        "message" => "email is required.",
        "attribute" => "email",
      )
    end
  end

  context "when the upstream API fails" do
    before do
      allow(mailing_list_resource).to receive(:find_member)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::Error)
    end

    it "returns 503 Service Unavailable" do
      get(api_mailing_list_show_members_path(query), headers:)

      expect(response).to have_http_status(:service_unavailable)
    end
  end

  context "without an API token" do
    it "returns 401 Unauthorized" do
      get(api_mailing_list_show_members_path(query))

      expect(response).to have_http_status(:unauthorized)
    end
  end

  context "when the legacy adapter is active" do
    before { allow(CRM::Client).to receive(:new).and_call_original }

    it "returns 501 Not Implemented" do
      get(api_mailing_list_show_members_path(query), headers:)

      expect(response).to have_http_status(:not_implemented)
      expect(response.parsed_body["errors"]).to contain_exactly(
        "error" => "NotImplemented",
        "message" => "CRM::Adapters::GetIntoTeachingLegacy::Resources::MailingListResource does not support #find_member",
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
      stub_request(:get, "#{base_url}/api/mailing_list/members").with(query: upstream_query).to_return(
        status: 200,
        body: member.to_h.transform_keys { |key| key.to_s.camelize(:lower) }.to_json,
        headers: { "Content-Type" => "application/json" },
      )
    end

    it "calls the upstream members endpoint and returns the member" do
      get(api_mailing_list_show_members_path(email: "johndoe@example.com", date_of_birth: "2000-01-01"), headers:)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include("candidate_id" => "d85a2f0b-290f-4931-98e2-e7d817ac38f3", "situation" => 222750000)
      expect(a_request(:get, "#{base_url}/api/mailing_list/members").with(query: upstream_query)).to have_been_made
    end
  end
end
