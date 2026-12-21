# frozen_string_literal: true

module HipcallSdk
  class SipTokenResource < Resource
    def create(**attributes)
      response = post_request("sip/token", body: attributes)
      build_object(response, Object)
    end
  end
end
