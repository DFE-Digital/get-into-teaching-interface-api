class API::OperationsController < API::ApplicationController
  def health_check
    render json: crm_client.operations.health_check
  end

  def crm_diagnostics
    render json: crm_client.operations.crm_diagnostics
  end
end
