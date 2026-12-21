# frozen_string_literal: true

module HipcallSdk
  class VoicemailResource < Resource
    def list(**params)
      response = get_request("voicemails", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve(id:, **params)
      response = get_request("voicemails/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end
  end
end
