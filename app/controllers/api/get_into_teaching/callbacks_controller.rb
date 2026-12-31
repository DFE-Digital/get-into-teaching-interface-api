class API::GetIntoTeaching::CallbacksController < API::ApplicationController
  def create
    callback = GetIntoTeaching::Callback.new(
      client: crm_client,
      request_params:
    )

    if callback.create
      render status: :no_content
    else
      messages = callback.errors.map do |error|
        "#{error.attribute} #{error.message}"
      end
      render_errors(messages, :bad_request)
    end
  end

  def show
    render status: 200, json: crm_client.get_into_teaching.find_candidate(**search_params)
  end

private

  def request_params
    params.permit(GetIntoTeaching::Callback::ATTRIBUTES.map { |attr| attr[:name] })
  end

  def search_params
    params.permit(
      :email,
      :date_of_birth,
      :first_name,
      :last_name,
      :reference,
    ).transform_keys { |key| key.camelize(:lower) }
  end
end
