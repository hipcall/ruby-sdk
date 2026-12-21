# frozen_string_literal: true

module HipcallSdk
  class TagResource < Resource
    def list(**params)
      response = get_request("tags", params: params)
      Collection.from_response(response, key: "data", type: Tag)
    end
  end
end
