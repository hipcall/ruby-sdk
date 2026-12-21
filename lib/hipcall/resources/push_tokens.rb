# frozen_string_literal: true

module HipcallSdk
  class PushTokenResource < Resource
    def create(**attributes)
      response = post_request("push/token", body: attributes)
      build_object(response, Object)
    end

    def delete(**params)
      delete_request("push/token", params: params)
    end
  end
end
