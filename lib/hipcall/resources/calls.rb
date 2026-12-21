module HipcallSdk
	class CallResource < Resource
		def list(**params)
			response = get_request("calls", params: params)
			Collection.from_response(response, key: "data", type: Call)
		end

		def retrieve(year:, mounth:, day:, call_uuid:)
			Call.new get_request("calls/#{year}/#{mounth}/#{day}/#{call_uuid}").body.dig("data")
		end
	
    def retrieve_by_id(id:, **params)
      response = get_request("calls/#{encode_segment(id)}", params: params)
      build_object(response, Call)
    end

    def create_announcement(**attributes)
      response = post_request("calls/announcement", body: attributes)
      build_object(response, Object)
    end

    def list_cards(call_id:, **params)
      response = get_request("calls/#{encode_segment(call_id)}/cards", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create_card(call_id:, **attributes)
      response = post_request("calls/#{encode_segment(call_id)}/cards", body: attributes)
      build_object(response, Object)
    end

    def list_comments(call_id:, **params)
      response = get_request("calls/#{encode_segment(call_id)}/comments", params: params)
      Collection.from_response(response, key: "data", type: Comment)
    end

    def create_comment(call_id:, **attributes)
      response = post_request("calls/#{encode_segment(call_id)}/comments", body: attributes)
      build_object(response, Comment)
    end

    def list_tags(call_id:, **params)
      response = get_request("calls/#{encode_segment(call_id)}/tags", params: params)
      Collection.from_response(response, key: "data", type: Tag)
    end

    def create_tags(call_id:, **attributes)
      response = post_request("calls/#{encode_segment(call_id)}/tags", body: attributes)
      build_object(response, Tag)
    end

    def delete_tag(call_id:, id:, **params)
      delete_request("calls/#{encode_segment(call_id)}/tags/#{encode_segment(id)}", params: params)
    end

    def get_disposition(call_id:, **params)
      response = get_request("calls/#{encode_segment(call_id)}/disposition", params: params)
      build_object(response, Object)
    end

    def update_disposition(call_id:, **attributes)
      response = put_request("calls/#{encode_segment(call_id)}/disposition", body: attributes)
      build_object(response, Object)
    end

    def get_deal(call_id:, **params)
      response = get_request("calls/#{encode_segment(call_id)}/deal", params: params)
      build_object(response, Object)
    end

    def update_deal(call_id:, **attributes)
      response = put_request("calls/#{encode_segment(call_id)}/deal", body: attributes)
      build_object(response, Object)
    end
end
end
