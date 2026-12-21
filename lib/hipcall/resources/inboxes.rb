# frozen_string_literal: true

module HipcallSdk
  class InboxResource < Resource
    def list(**params)
      response = get_request("inbox", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve(id:, **params)
      response = get_request("inbox/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update(id:, **attributes)
      response = patch_request("inbox/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def replace(id:, **attributes)
      response = put_request("inbox/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def send_template_message(inbox_id:, **attributes)
      response = post_request("inbox/#{encode_segment(inbox_id)}/messages/template", body: attributes)
      build_object(response, Object)
    end

    def retrieve_template_message(inbox_id:, id:, **params)
      response = get_request("inbox/#{encode_segment(inbox_id)}/messages/template/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end
  end
end
