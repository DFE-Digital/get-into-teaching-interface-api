class API::MailingList::MembersController < API::ApplicationController
  def create
    member = MailingList::Member.new(
      client: crm_client,
      request_params:
    )

    if response = member.create
      render status: 200, json: response
    else
      messages = member.errors.map do |error|
        "#{error.attribute} #{error.message}"
      end
      render_errors(messages, :bad_request)
    end
  end

  def show
    render status: 200, json: crm_client.mailing_list.find_member(**search_params)
  end

  private

  def request_params
    params.permit(
      MailingList::Member::ATTRIBUTES.map { |attr| attr[:name] }
    )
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
