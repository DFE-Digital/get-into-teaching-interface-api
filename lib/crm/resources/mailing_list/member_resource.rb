module CRM
  module Resources
    module MailingList
      class MemberResource < BaseStruct
        attribute :candidate_id, Types::String.optional
        attribute :qualification_id, Types::String.optional
        attribute :preferred_teaching_subject_id, Types::String.optional
        attribute :accepted_policy_id, Types::String.optional
        attribute :consideration_journey_stage_id, Types::Integer.optional
        attribute :email, Types::String
        attribute :first_name, Types::String.optional
        attribute :last_name, Types::String.optional
        attribute :address_postcode, Types::String.optional
        attribute :graduation_year, Types::Integer.optional
        attribute :degree_status_id, Types::Integer.optional
        attribute :welcome_guide_variant, Types::String.optional
        attribute :situation, Types::Integer.optional
        attribute :citizenship, Types::Integer.optional
        attribute :visa_status, Types::Integer.optional
        attribute :location, Types::Integer.optional
        attribute :channel_id, Types::Integer.optional
        attribute :creation_channel_source_id, Types::Integer.optional
        attribute :creation_channel_service_id, Types::Integer.optional
        attribute :creation_channel_activity_id, Types::Integer.optional
        attribute :already_subscribed_to_events, Types::Params::Bool
        attribute :already_subscribed_to_mailing_list, Types::Params::Bool
        attribute :already_subscribed_to_teacher_training_adviser, Types::Params::Bool
      end
    end
  end
end
