# frozen_string_literal: true

module HipcallSdk
  class WebhookResource < Resource
    def list(**params)
      response = get_request("webhooks", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create(**attributes)
      response = post_request("webhooks", body: attributes)
      build_object(response, Object)
    end

    def retrieve(id:, **params)
      response = get_request("webhooks/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update(id:, **attributes)
      response = patch_request("webhooks/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def delete(id:, **params)
      delete_request("webhooks/#{encode_segment(id)}", params: params)
    end

    def rotate_secret(webhook_id:, **attributes)
      response = post_request("webhooks/#{encode_segment(webhook_id)}/rotate-secret", body: attributes)
      build_object(response, Object)
    end

    def send_test(webhook_id:, **attributes)
      response = post_request("webhooks/#{encode_segment(webhook_id)}/test", body: attributes)
      build_object(response, Object)
    end

    def list_deliveries(webhook_id:, **params)
      response = get_request("webhooks/#{encode_segment(webhook_id)}/deliveries", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve_delivery(webhook_id:, delivery_id:, **params)
      response = get_request("webhooks/#{encode_segment(webhook_id)}/deliveries/#{encode_segment(delivery_id)}", params: params)
      build_object(response, Object)
    end

    def resend_delivery(webhook_id:, delivery_id:, **attributes)
      response = post_request("webhooks/#{encode_segment(webhook_id)}/deliveries/#{encode_segment(delivery_id)}/resend", body: attributes)
      build_object(response, Object)
    end

    def resend_failed_deliveries(webhook_id:, **attributes)
      response = post_request("webhooks/#{encode_segment(webhook_id)}/resend-failed", body: attributes)
      build_object(response, Object)
    end

    def list_event_types(**params)
      response = get_request("webhook-event-types", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end
  end
end
