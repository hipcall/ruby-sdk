# frozen_string_literal: true

module HipcallSdk
  class KnowledgeBaseResource < Resource
    def list_contents(**params)
      response = get_request("contents", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def retrieve_content(id:, **params)
      response = get_request("contents/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def list_categories(content_id:, **params)
      response = get_request("contents/#{encode_segment(content_id)}/categories", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create_category(content_id:, **attributes)
      response = post_request("contents/#{encode_segment(content_id)}/categories", body: attributes)
      build_object(response, Object)
    end

    def reorder_categories(content_id:, **attributes)
      response = put_request("contents/#{encode_segment(content_id)}/categories/order", body: attributes)
      build_object(response, Object)
    end

    def update_category(id:, **attributes)
      response = patch_request("categories/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def reorder_category_articles(id:, **attributes)
      response = put_request("categories/#{encode_segment(id)}/articles/order", body: attributes)
      build_object(response, Object)
    end

    def list_articles(content_id:, **params)
      response = get_request("contents/#{encode_segment(content_id)}/articles", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create_article(content_id:, **attributes)
      response = post_request("contents/#{encode_segment(content_id)}/articles", body: attributes)
      build_object(response, Object)
    end

    def upsert_article_by_key(content_id:, external_key:, **attributes)
      response = put_request("contents/#{encode_segment(content_id)}/articles/by-key/#{encode_segment(external_key)}", body: attributes)
      build_object(response, Object)
    end

    def find_article_text_matches(content_id:, **attributes)
      response = post_request("contents/#{encode_segment(content_id)}/articles/text-matches", body: attributes)
      build_object(response, Object)
    end

    def retrieve_article(id:, **params)
      response = get_request("articles/#{encode_segment(id)}", params: params)
      build_object(response, Object)
    end

    def update_article(id:, **attributes)
      response = patch_request("articles/#{encode_segment(id)}", body: attributes)
      build_object(response, Object)
    end

    def publish_article(id:, **attributes)
      response = post_request("articles/#{encode_segment(id)}/publish", body: attributes)
      build_object(response, Object)
    end

    def retrieve_article_working_copy(id:, **params)
      response = get_request("articles/#{encode_segment(id)}/working-copy", params: params)
      build_object(response, Object)
    end

    def update_article_working_copy(id:, **attributes)
      response = put_request("articles/#{encode_segment(id)}/working-copy", body: attributes)
      build_object(response, Object)
    end

    def delete_article_working_copy(id:, **params)
      delete_request("articles/#{encode_segment(id)}/working-copy", params: params)
    end

    def submit_article(id:, **attributes)
      response = post_request("articles/#{encode_segment(id)}/submit", body: attributes)
      build_object(response, Object)
    end

    def withdraw_article_submission(id:, **params)
      delete_request("articles/#{encode_segment(id)}/submit", params: params)
    end
  end
end
