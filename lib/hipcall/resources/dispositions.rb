# frozen_string_literal: true

module HipcallSdk
  class DispositionResource < Resource
    def list(**params)
      response = get_request("dispositions", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end
  end
end
