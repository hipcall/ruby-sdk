# frozen_string_literal: true

module HipcallSdk
  class MediaResource < Resource
    def list(**params)
      response = get_request("media", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create(**attributes)
      response = post_request("media", body: attributes)
      build_object(response, Object)
    end

    def retrieve(uuid:, **params)
      response = get_request("media/#{encode_segment(uuid)}", params: params)
      build_object(response, Object)
    end

    def list_usages(uuid:, **params)
      response = get_request("media/#{encode_segment(uuid)}/usages", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end
  end
end
