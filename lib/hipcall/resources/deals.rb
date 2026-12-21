# frozen_string_literal: true

module HipcallSdk
  class DealResource < Resource
    def list_activities(deal_id:, **params)
      response = get_request("deals/#{encode_segment(deal_id)}/activities", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list(**params)
      response = get_request("deals", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create(**attributes)
      response = post_request("deals", body: attributes)
      build_object(response, Object)
    end

    def custom_fields(**params)
      response = get_request("deals/custom-fields", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve(id:, **params)
      response = get_request("deals/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update(id:, **attributes)
      response = patch_request("deals/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def list_comments(deal_id:, **params)
      response = get_request("deals/#{encode_segment(deal_id)}/comments", params: params)
      Collection.from_response(response, key: "data", type: Comment)
    end

    def create_comment(deal_id:, **attributes)
      response = post_request("deals/#{encode_segment(deal_id)}/comments", body: attributes)
      build_object(response, Comment)
    end

    def set_stage(id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/stage", body: attributes)
      build_object(response, Object)
    end

    def mark_won(id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/won", body: attributes)
      build_object(response, Object)
    end

    def mark_lost(id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/lost", body: attributes)
      build_object(response, Object)
    end

    def reopen(id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/reopen", body: attributes)
      build_object(response, Object)
    end

    def set_line_items(id:, **attributes)
      response = put_request("deals/#{encode_segment(id)}/line-items", body: attributes)
      build_object(response, Object)
    end

    def end_line_item_early(id:, line_id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/line-items/#{encode_segment(line_id)}/end-early", body: attributes)
      build_object(response, Object)
    end

    def cancel_line_item_early_end(id:, line_id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/line-items/#{encode_segment(line_id)}/end-early/cancel", body: attributes)
      build_object(response, Object)
    end

    def end_deal(id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/end", body: attributes)
      build_object(response, Object)
    end

    def update_deal_end(id:, **attributes)
      response = patch_request("deals/#{encode_segment(id)}/end", body: attributes)
      build_object(response, Object)
    end

    def remove_deal_end(id:, **attributes)
      response = post_request("deals/#{encode_segment(id)}/end/remove", body: attributes)
      build_object(response, Object)
    end

    def set_payment_terms(deal_id:, **attributes)
      response = put_request("deals/#{encode_segment(deal_id)}/payment-terms", body: attributes)
      build_object(response, Object)
    end

    def set_automatic_actions(deal_id:, **attributes)
      response = put_request("deals/#{encode_segment(deal_id)}/automatic-actions", body: attributes)
      build_object(response, Object)
    end

    def list_payments(deal_id:, **params)
      response = get_request("deals/#{encode_segment(deal_id)}/payments", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create_payment(deal_id:, **attributes)
      response = post_request("deals/#{encode_segment(deal_id)}/payments", body: attributes)
      build_object(response, Object)
    end

    def refund_payment(deal_id:, id:, **attributes)
      response = post_request("deals/#{encode_segment(deal_id)}/payments/#{encode_segment(id)}/refunds", body: attributes)
      build_object(response, Object)
    end

    def decide_payment_refund(deal_id:, payment_id:, id:, **attributes)
      response = post_request("deals/#{encode_segment(deal_id)}/payments/#{encode_segment(payment_id)}/refunds/#{encode_segment(id)}/service", body: attributes)
      build_object(response, Object)
    end

    def void_payment(deal_id:, id:, **attributes)
      response = post_request("deals/#{encode_segment(deal_id)}/payments/#{encode_segment(id)}/void", body: attributes)
      build_object(response, Object)
    end

    def list_payment_schedule(deal_id:, **params)
      response = get_request("deals/#{encode_segment(deal_id)}/payment-schedule", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def update_payment_schedule(deal_id:, id:, **attributes)
      response = patch_request("deals/#{encode_segment(deal_id)}/payment-schedule/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def fulfill_payment_schedule(deal_id:, id:, **attributes)
      response = post_request("deals/#{encode_segment(deal_id)}/payment-schedule/#{encode_segment(id)}/fulfillments", body: attributes)
      build_object(response, Object)
    end

    def set_payment_schedule_prior_answer(deal_id:, **attributes)
      response = put_request("deals/#{encode_segment(deal_id)}/payment-schedule/prior-answer", body: attributes)
      build_object(response, Object)
    end
  end
end
