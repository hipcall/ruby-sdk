# frozen_string_literal: true

module HipcallSdk
  class AttributionResource < Resource
    def create(**attributes)
      response = post_request("attribution", body: attributes)
      build_object(response, Object)
    end
  end
end
