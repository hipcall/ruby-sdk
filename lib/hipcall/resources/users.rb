module HipcallSdk
	class UserResource < Resource
		def list(**params)
			response = get_request("users", params: params)
			Collection.from_response(response, key: "data", type: User)
		end

		def retrieve(user_id:)
			User.new get_request("users/#{user_id}").body.dig("data")
		end
	
    def update(id:, **attributes)
      response = patch_request("users/#{encode_segment(id)}", body: attributes)
      build_object(response, User)
    end

    def replace(id:, **attributes)
      response = put_request("users/#{encode_segment(id)}", body: attributes)
      build_object(response, User)
    end

    def today_stats(user_id:, **params)
      response = get_request("users/#{encode_segment(user_id)}/stats/today", params: params)
      build_object(response, Object)
    end

    def call(user_id:, **attributes)
      response = post_request("users/#{encode_segment(user_id)}/call", body: attributes)
      build_object(response, Object)
    end
end
end
