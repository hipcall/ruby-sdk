module HipcallSdk
	class ExtensionResource < Resource
		def list(**params)
			response = get_request("extensions", params: params)
			Collection.from_response(response, key: "data", type: Extension)
		end

		def retrieve(extension_id:)
			Extension.new get_request("extensions/#{extension_id}").body.dig("data")
		end
	
    def call(extension_id:, **attributes)
      response = post_request("extensions/#{encode_segment(extension_id)}/call", body: attributes)
      build_object(response, Object)
    end
end
end
