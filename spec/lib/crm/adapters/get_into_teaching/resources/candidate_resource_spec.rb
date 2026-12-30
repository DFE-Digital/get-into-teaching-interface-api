require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeaching::Resources::CandidatesResource do
  let(:base_url) { "https://test.example.com" }
  let(:client) { CRM::Adapters::GetIntoTeaching::Client.new(base_url:, api_token: "test-api-key") }

  subject(:resource) { described_class.new(client) }

  describe "#create_access_token" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.create_access_token({}) }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#find" do
    let(:params) { { "email" => "johndoe@example.com", "dateOfBirth" => "2000-01-01" } }

    context "when the candidate exists" do
      before do
        stub_request(:get, "#{base_url}/api/candidates").with(query: params).to_return(status: 200)
      end

      it "sends the params as a query string and returns the response" do
        response = resource.find(**params.symbolize_keys)

        expect(response).to be_a(Faraday::Response)
        expect(response.status).to eq(200)
        expect(a_request(:get, "#{base_url}/api/candidates").with(query: params)).to have_been_made.once
      end
    end

    context "when the candidate does not exist" do
      let(:errors) { [ { "error" => "NotFound", "message" => "Candidate with johndoe@example.com not found" } ] }

      before do
        stub_request(:get, "#{base_url}/api/candidates").with(query: params).to_return(
          status: 404,
          body: { errors: }.to_json,
          headers: { "Content-Type" => "application/json" },
        )
      end

      it "raises NotFoundError carrying the upstream errors" do
        expect { resource.find(**params.symbolize_keys) }
          .to raise_error(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError) { |error| expect(error.errors).to eq(errors) }
      end
    end
  end
end
