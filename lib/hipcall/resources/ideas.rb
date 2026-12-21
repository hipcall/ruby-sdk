# frozen_string_literal: true

module HipcallSdk
  class IdeaResource < Resource
    def list(**params)
      response = get_request("ideas", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create(**attributes)
      response = post_request("ideas", body: attributes)
      build_object(response, Object)
    end

    def retrieve(id:, **params)
      response = get_request("ideas/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update(id:, **attributes)
      response = patch_request("ideas/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def vote(id:, **attributes)
      response = post_request("ideas/#{encode_segment(id)}/votes", body: attributes)
      build_object(response, Object)
    end

    def create_comment(id:, **attributes)
      response = post_request("ideas/#{encode_segment(id)}/comments", body: attributes)
      build_object(response, Comment)
    end

    def set_status(id:, **attributes)
      response = post_request("ideas/#{encode_segment(id)}/status", body: attributes)
      build_object(response, Object)
    end

    def merge(id:, **attributes)
      response = post_request("ideas/#{encode_segment(id)}/merge", body: attributes)
      build_object(response, Object)
    end

    def link_ticket(id:, **attributes)
      response = post_request("ideas/#{encode_segment(id)}/tickets", body: attributes)
      build_object(response, Object)
    end

    def unlink_ticket(id:, ticket_id:, **params)
      delete_request("ideas/#{encode_segment(id)}/tickets/#{encode_segment(ticket_id)}", params: params)
    end

    def list_announcements(**params)
      response = get_request("idea-announcements", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create_announcement(**attributes)
      response = post_request("idea-announcements", body: attributes)
      build_object(response, Object)
    end

    def publish_announcement(id:, **attributes)
      response = post_request("idea-announcements/#{encode_segment(id)}/publish", body: attributes)
      build_object(response, Object)
    end
  end
end
