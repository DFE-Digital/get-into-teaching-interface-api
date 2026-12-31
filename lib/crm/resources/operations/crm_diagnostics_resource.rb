module CRM
  module Resources
    module Operations
      class CRMDiagnosticsResource < BaseStruct
        attribute :configured,              Types::Bool
        attribute :url,                     Types::String.optional
        attribute :client_id,               Types::String.optional
        attribute :client_secret_length,    Types::Integer
        attribute :using_connection_string, Types::Bool
        attribute? :mode,                        Types::String.optional
        attribute? :is_ready,                    Types::Bool.optional
        attribute? :last_error,                  Types::String.optional
        attribute? :last_exception,              Types::String.optional
        attribute? :connected_org_unique_name,   Types::String.optional
        attribute? :connected_org_friendly_name, Types::String.optional
        attribute? :connected_org_version,       Types::String.optional
        attribute? :connected_org_uri,           Types::String.optional
        attribute? :who_am_i, Types::Hash.schema(
          user_id: Types::String.optional,
          business_unit_id: Types::String.optional,
          organization_id: Types::String.optional,
        ).optional
        attribute? :error,                       Types::String.optional
        attribute? :message,                     Types::String.optional
        attribute? :inner,                       Types::String.optional
      end
    end
  end
end
