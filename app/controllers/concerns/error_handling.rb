# frozen_string_literal: true

module ErrorHandling
  extend ActiveSupport::Concern

  included do
    # Error must be declared first. Rails searches rescue_handlers in reverse declaration order
    # (last-declared wins). Since NotFoundError < Error, both handlers match a NotFoundError;
    # declaring Error first ensures the NotFoundError handler (declared last) takes priority.
    rescue_from CRM::Adapters::GetIntoTeachingLegacy::Resource::Error,
                CRM::Adapters::GetIntoTeaching::Resource::Error do
      render_errors([ I18n.t("api.errors.service_unavailable") ], :service_unavailable)
    end

    rescue_from CRM::Adapters::GetIntoTeachingLegacy::Resource::NotFoundError,
                CRM::Adapters::GetIntoTeaching::Resource::NotFoundError do |exception|
      if exception.respond_to?(:errors) && exception.errors.present?
        render json: { errors: exception.errors }, status: :not_found
      else
        resource_name = not_found_resource_name
        render json: {
          error: {
            message: I18n.t("api.errors.not_found", resource: resource_name.singularize.humanize.downcase, id: not_found_id),
            resource: resource_name,
            id: not_found_id,
          },
        }, status: :not_found
      end
    end

    rescue_from CRM::Adapters::GetIntoTeachingLegacy::Resource::BadRequestError,
                CRM::Adapters::GetIntoTeaching::Resource::BadRequestError do |exception|
      render_error_objects(exception.errors, :bad_request)
    end

    rescue_from CRM::UnsupportedResourceError do |exception|
      render_errors([ exception.message ], :not_implemented)
    end

    rescue_from CRM::Adapters::GetIntoTeachingLegacy::Resource::UnauthorizedError,
                CRM::Adapters::GetIntoTeaching::Resource::UnauthorizedError do |exception|
      render_errors([ exception.message ], :unauthorized)
    end

    rescue_from CRM::Adapters::GetIntoTeachingLegacy::Resource::Forbidden,
                CRM::Adapters::GetIntoTeaching::Resource::Forbidden do |exception|
      render_errors([ exception.message ], :forbidden)
    end

    rescue_from CRM::AccessToken::Error do |exception|
      render_errors([ I18n.t("api.errors.service_unavailable") ], :service_unavailable)
    end

    rescue_from ActionController::ParameterMissing do |exception|
      render_errors([ exception.message ], :bad_request)
    end

    private

    def not_found_resource_name
      controller_name
    end

    def not_found_id
      params[:id]
    end
  end
end
