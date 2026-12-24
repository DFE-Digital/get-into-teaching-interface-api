class API::OperationsController < API::ApplicationController
  def health_check
    render json: crm_client.operations.health_check
  end
end
