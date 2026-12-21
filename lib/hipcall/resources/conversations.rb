# frozen_string_literal: true

module HipcallSdk
  class ConversationResource < Resource
    def list(**params)
      response = get_request("conversations", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve(id:, **params)
      response = get_request("conversations/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update(id:, **attributes)
      response = patch_request("conversations/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def replace(id:, **attributes)
      response = put_request("conversations/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def list_messages(conversation_id:, **params)
      response = get_request("conversations/#{encode_segment(conversation_id)}/messages", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def send_text_message(conversation_id:, **attributes)
      response = post_request("conversations/#{encode_segment(conversation_id)}/messages/text", body: attributes)
      build_object(response, Object)
    end
  end
end
