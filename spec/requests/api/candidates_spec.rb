require "rails_helper"

RSpec.describe "GET /api/candidates", type: :request do
  include APIHelper

  let(:candidates_resource) { double }
  let(:query) { { email: "johndoe@example.com", date_of_birth: "2000-01-01", first_name: "John", last_name: "Doe", reference: "ABC123" } }

  before do
    allow(candidates_resource).to receive(:find).and_return(Faraday::Response.new(status: 200))
    allow(CRM::Client).to receive(:new).and_return(instance_double(CRM::Client, candidates: candidates_resource))
  end

  context "when the candidate exists" do
    it "returns 200 OK" do
      get(api_candidate_path(query), headers:)

      expect(response).to have_http_status(:ok)
    end

    it "forwards the search params to the CRM as camelCase" do
      get(api_candidate_path(query), headers:)

      expect(candidates_resource).to have_received(:find).with(
        "email" => "johndoe@example.com",
        "dateOfBirth" => "2000-01-01",
        "firstName" => "John",
        "lastName" => "Doe",
        "reference" => "ABC123",
      )
    end

    it "does not forward unpermitted params" do
      get(api_candidate_path(email: "johndoe@example.com", id: "123", foo: "bar"), headers:)

      expect(candidates_resource).to have_received(:find).with("email" => "johndoe@example.com")
    end

    it "does not cache the result" do
      2.times { get(api_candidate_path(query), headers:) }

      expect(candidates_resource).to have_received(:find).twice
    end
  end

  context "when the upstream API returns a 404 with errors" do
    let(:errors) { [ { "error" => "NotFound", "message" => "Candidate with johndoe@example.com not found" } ] }

    before do
      allow(candidates_resource).to receive(:find)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError.new("not found", errors:))
    end

    it "returns 404 with the upstream errors" do
      get(api_candidate_path(query), headers:)

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body).to eq("errors" => errors)
    end
  end

  context "when the upstream API returns a 404 without errors" do
    before do
      allow(candidates_resource).to receive(:find)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError)
    end

    it "returns 404 with the default error format" do
      get(api_candidate_path(query), headers:)

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body["error"]).to include("resource" => "candidates")
    end
  end

  context "when the upstream API fails" do
    before do
      allow(candidates_resource).to receive(:find)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::Error)
    end

    it "returns 503 Service Unavailable" do
      get(api_candidate_path(query), headers:)

      expect(response).to have_http_status(:service_unavailable)
    end
  end

  context "without an API token" do
    it "returns 401 Unauthorized" do
      get(api_candidate_path(query))

      expect(response).to have_http_status(:unauthorized)
    end
  end

  context "when the legacy adapter is active" do
    before { allow(CRM::Client).to receive(:new).and_call_original }

    it "returns 501 Not Implemented" do
      get(api_candidate_path(query), headers:)

      expect(response).to have_http_status(:not_implemented)
      expect(response.parsed_body["errors"]).to contain_exactly(
        "error" => "NotImplemented",
        "message" => "CRM::Adapters::GetIntoTeachingLegacy::Resources::CandidatesResource does not support #find",
      )
    end
  end

  context "when the current adapter is active" do
    let(:base_url) { ENV.fetch("GET_INTO_TEACHING_BASE_URL") }

    before do
      create(:feature, :active)
      allow(CRM::AccessToken).to receive(:fetch).and_return("crm-token")
      allow(CRM::Client).to receive(:new).and_call_original
      stub_request(:get, "#{base_url}/api/candidates").with(query: { email: "johndoe@example.com" }).to_return(status: 200)
    end

    it "calls the upstream candidates endpoint and returns 200 OK" do
      get(api_candidate_path(email: "johndoe@example.com"), headers:)

      expect(response).to have_http_status(:ok)
      expect(a_request(:get, "#{base_url}/api/candidates").with(query: { email: "johndoe@example.com" })).to have_been_made
    end
  end
end
