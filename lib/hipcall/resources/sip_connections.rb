# frozen_string_literal: true

module HipcallSdk
  class SipConnectionResource < Resource
    def list(**params)
      response = get_request("sip-connections", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create(**attributes)
      response = post_request("sip-connections", body: attributes)
      build_object(response, Object)
    end

    def retrieve(id:, **params)
      response = get_request("sip-connections/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update(id:, **attributes)
      response = patch_request("sip-connections/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def reset_password(id:, **attributes)
      response = post_request("sip-connections/#{encode_segment(id)}/reset-password", body: attributes)
      build_object(response, Object)
    end
  end
end
