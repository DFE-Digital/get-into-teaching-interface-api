class API::CandidatesController < API::ApplicationController
  def show
    crm_client.candidates.find(**search_params)
    head :ok
  end

  private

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
