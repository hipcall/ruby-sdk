# frozen_string_literal: true

module HipcallSdk
  class SalesResource < Resource
    def list_payments(**params)
      response = get_request("payments", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def fulfill_payment(id:, **attributes)
      response = post_request("payments/#{encode_segment(id)}/fulfillments", body: attributes)
      build_object(response, Object)
    end

    def list_pipelines(**params)
      response = get_request("pipelines", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list_products(**params)
      response = get_request("products", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve_product(id:, **params)
      response = get_request("products/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def list_product_categories(**params)
      response = get_request("product-categories", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create_customer_portal_session(**attributes)
      response = post_request("customer_portal_sessions", body: attributes)
      build_object(response, Object)
    end
  end
end
