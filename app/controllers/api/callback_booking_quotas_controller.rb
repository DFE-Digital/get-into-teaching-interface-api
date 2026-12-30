class API::CallbackBookingQuotasController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.callback_booking_quotas.all(**search_params)
    end
    render json: data
  end

  private

  def search_params
    params.permit(
      :start_at,
      :end_at,
    ).transform_keys { |key| key.camelize(:lower) }
  end
end
