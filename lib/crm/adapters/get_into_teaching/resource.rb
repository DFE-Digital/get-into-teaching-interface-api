module CRM
  module Adapters
    module GetIntoTeaching
      class Resource
        include CRM::UnsupportedResource

        class Error < StandardError; end
        class NotFoundError < StandardError
          attr_reader :errors

          def initialize(message = nil, errors: nil)
            super(message)
            @errors = errors
          end
        end
        class UnauthorizedError < StandardError; end
        class Forbidden < StandardError; end
        class BadRequestError < StandardError
          attr_reader :errors
          def initialize(errors)
            @errors = errors
          end
        end
        ErrorObjects = Data.define(:attribute, :message) do
          def initialize(attribute: "body", message:)
            super
          end
        end

        attr_reader :client

        def initialize(client)
          @client = client
        end

        def response_to_collection(response, type:)
          body = response.body || []
          body.map do |attrs|
            type.new(**underscore_and_sym_keys(attrs))
          end
        end

        def response_to_type(response, type:)
          body = response.body || {}
            type.new(**underscore_and_sym_keys(body))
        end

        def get_request(url, params: {}, headers: {})
          handle_response client.connection.get(url, params, headers)
        end

        def post_request(url, body:, headers: {}, params: {})
          handle_response client.connection.post(url, body, headers) do |request|
            request.params.merge!(params)
          end
        end

        def patch_request(url, body:, headers: {})
          handle_response client.connection.patch(url, body, headers)
        end

        def put_request(url, body:, headers: {})
          handle_response client.connection.put(url, body, headers)
        end

        def delete_request(url, params: {}, headers: {})
          handle_response client.connection.delete(url, params, headers)
        end

        def handle_response(response)
          case response.status
          when 400
            # This might need to change if the C# api returns errors in better format
            raise BadRequestError.new(build_error_object(response))
          when 401
            raise UnauthorizedError, "You did not supply valid authentication credentials. #{response.body["error"]}"
          when 403
            raise Forbidden, "You are not allowed to perform that action. #{response.body["error"]}"
          when 422
            raise Error, "Your request was well-formed but contained invalid data. #{response.body["errors"]}"
          when 404
            raise NotFoundError.new(
              "No results were found for your request. #{response.body["error"]}",
              errors: (response.body["errors"].presence if response.body.is_a?(Hash)),
            )
          when 500
            raise Error, "We were unable to perform the request due to server-side problems. #{response.body["error"]}"
          when 503
            raise Error, "We were unable to perform the request, due to ongoing maintenance. #{response.body["error"]}"
          else
            nil
          end

          response
        end

        private

        def underscore_and_sym_keys(attrs)
          attrs.deep_transform_keys(&:underscore).deep_transform_keys(&:to_sym)
        end

        def build_error_object(response)
          body = response.body
          body = JSON.parse(body) if body.is_a?(String)
          errors = body.is_a?(Hash) ? body["errors"] : nil

          case errors
          when Array
            errors.map do |error|
              key = error["error"].to_s
              ErrorObjects.new(
                attribute: key.blank? || key == "BadRequest" ? "body" : key.underscore,
                message: error["message"],
              )
            end
          when Hash
            errors.map do |key, value|
              ErrorObjects.new(
                attribute: key,
                message: Array(value).first,
              )
            end
          else
            [ ErrorObjects.new(message: response.body.to_s) ]
          end
        rescue JSON::ParserError
          [ ErrorObjects.new(message: response.body.to_s) ]
        end
      end
    end
  end
end
