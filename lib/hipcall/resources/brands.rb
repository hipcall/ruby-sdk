# frozen_string_literal: true

module HipcallSdk
  class BrandResource < Resource
    def list(**params)
      response = get_request("brands", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve(id:, **params)
      response = get_request("brands/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end
  end
end
