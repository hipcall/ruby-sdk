# frozen_string_literal: true

module HipcallSdk
  class MobileDeviceResource < Resource
    def create(**attributes)
      response = post_request("mobile/devices", body: attributes)
      build_object(response, Object)
    end

    def update(device_id:, **attributes)
      response = patch_request("mobile/devices/#{encode_segment(device_id)}", body: attributes)
      build_object(response, Object)
    end

    def delete(device_id:, **params)
      delete_request("mobile/devices/#{encode_segment(device_id)}", params: params)
    end
  end
end
