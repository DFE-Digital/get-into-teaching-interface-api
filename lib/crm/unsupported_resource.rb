module CRM
  module UnsupportedResource
    def method_missing(name, *)
      raise CRM::UnsupportedResourceError, "#{self.class.name} does not support ##{name}"
    end

    def respond_to_missing?(*) = false
  end
end
