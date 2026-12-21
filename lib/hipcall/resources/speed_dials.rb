# frozen_string_literal: true

module HipcallSdk
  class SpeedDialResource < Resource
    def list(**params)
      response = get_request("speed-dials", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create(**attributes)
      response = post_request("speed-dials", body: attributes)
      build_object(response, Object)
    end

    def retrieve(id:, **params)
      response = get_request("speed-dials/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update(id:, **attributes)
      response = patch_request("speed-dials/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end
  end
end
