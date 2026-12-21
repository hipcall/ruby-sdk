# frozen_string_literal: true

module HipcallSdk
  class ProcedureResource < Resource
    def list(**params)
      response = get_request("procedures", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve(uuid:, **params)
      response = get_request("procedures/#{encode_segment(uuid)}", params: params)
      build_object(response, Object)
    end
  end
end
