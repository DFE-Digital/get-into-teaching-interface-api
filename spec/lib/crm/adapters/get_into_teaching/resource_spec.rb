require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeaching::Resource do
  let(:concrete_resource) { Class.new(described_class).new(client) }
  let(:client) { instance_double(CRM::Adapters::GetIntoTeaching::Client, connection: connection) }
  let(:connection) { double }

  describe "#handle_response" do
    context "when status is 200" do
      let(:response) { double(status: 200, body: []) }

      it "returns the response" do
        expect(concrete_resource.handle_response(response)).to eq(response)
      end
    end

    context "when status is 400" do
      let(:response) { double(status: 400, body: '{"errors":{"field":["error message"]}}') }

      it "raises BadRequestError" do
        expect { concrete_resource.handle_response(response) }
          .to raise_error(described_class::BadRequestError)
      end
    end

    context "when status is 400 with an errors array" do
      let(:response) do
        double(
          status: 400,
          body: {
            "errors" => [
              { "error" => "DateOfBirth", "message" => "dateOfBirth is required." },
              { "error" => "BadRequest", "message" => "ids is required." },
            ],
          },
        )
      end

      it "maps each error to a readable error object" do
        expect { concrete_resource.handle_response(response) }
          .to raise_error(described_class::BadRequestError) { |error|
            expect(error.errors).to eq([
              described_class::ErrorObjects.new(attribute: "date_of_birth", message: "dateOfBirth is required."),
              described_class::ErrorObjects.new(attribute: "body", message: "ids is required."),
            ])
          }
      end
    end

    context "when status is 400 with an unexpected body" do
      let(:response) { double(status: 400, body: "Something went wrong") }

      it "falls back to the raw body" do
        expect { concrete_resource.handle_response(response) }
          .to raise_error(described_class::BadRequestError) { |error|
            expect(error.errors).to eq([ described_class::ErrorObjects.new(message: "Something went wrong") ])
          }
      end
    end

    {
      401 => { class: described_class::UnauthorizedError, message: "You did not supply valid authentication credentials" },
      403 => { class: described_class::Forbidden, message: "You are not allowed to perform that action" },
      500 => { class: described_class::Error, message: "We were unable to perform the request due to server-side problems" },
      503 => { class: described_class::Error, message: "We were unable to perform the request, due to ongoing maintenance" },
    }.each do |status, config|
      context "when status is #{status}" do
        let(:response) { double(status: status, body: { "error" => "details" }) }

        it "raises #{config[:class].name.split('::').last}" do
          expect { concrete_resource.handle_response(response) }
            .to raise_error(config[:class], /#{Regexp.escape(config[:message])}/)
        end
      end
    end

    context "when status is 404" do
      let(:response) { double(status: 404, body: { "error" => "details" }) }

      it "raises Resource::NotFoundError specifically" do
        expect { concrete_resource.handle_response(response) }
          .to raise_error(described_class::NotFoundError, /No results were found/)
      end

      context "when the body contains errors" do
        let(:errors) { [ { "error" => "NotFound", "message" => "Candidate with a@b.com not found" } ] }
        let(:response) { double(status: 404, body: { "errors" => errors }) }

        it "exposes the upstream errors" do
          expect { concrete_resource.handle_response(response) }
            .to raise_error(described_class::NotFoundError) { |e| expect(e.errors).to eq(errors) }
        end
      end

      context "when the body is not JSON" do
        let(:response) { double(status: 404, body: "Not Found: no errors here") }

        it "does not expose any errors" do
          expect { concrete_resource.handle_response(response) }
            .to raise_error(described_class::NotFoundError) { |e| expect(e.errors).to be_nil }
        end
      end
    end

    context "when status is 422" do
      let(:response) { double(status: 422, body: { "errors" => [ "invalid field" ] }) }

      it "raises Resource::Error" do
        expect { concrete_resource.handle_response(response) }
          .to raise_error(described_class::Error, /Your request was well-formed but contained invalid data/)
      end
    end
  end

  describe "#response_to_collection" do
    let(:response) do
      double(body: [
        { "Id" => "abc-123", "Value" => "United Kingdom", "IsoCode" => "GB" },
      ])
    end

    it "returns an array of the given type" do
      result = concrete_resource.response_to_collection(response, type: CRM::Resources::LookUpItems::CountryResource)

      expect(result).to contain_exactly(
        CRM::Resources::LookUpItems::CountryResource.new(id: "abc-123", value: "United Kingdom", iso_code: "GB")
      )
    end

    it "transforms camelCase keys to snake_case" do
      result = concrete_resource.response_to_collection(response, type: CRM::Resources::LookUpItems::CountryResource)
      country = result.first

      expect(country.iso_code).to eq("GB")
    end

    context "when response body is nil" do
      let(:response) { double(body: nil) }

      it "returns an empty array" do
        result = concrete_resource.response_to_collection(response, type: CRM::Resources::LookUpItems::CountryResource)

        expect(result).to be_empty
      end
    end
  end

  describe "#get_request" do
    let(:response) { double(status: 200, body: []) }

    before { allow(connection).to receive(:get).and_return(response) }

    it "delegates to the connection" do
      concrete_resource.get_request("/api/test")

      expect(connection).to have_received(:get).with("/api/test", {}, {})
    end

    it "returns the response" do
      expect(concrete_resource.get_request("/api/test")).to eq(response)
    end
  end
end
