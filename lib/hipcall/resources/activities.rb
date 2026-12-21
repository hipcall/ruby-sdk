# frozen_string_literal: true

module HipcallSdk
  class ActivityResource < Resource
    def create(**attributes)
      response = post_request("activities", body: attributes)
      build_object(response, Object)
    end

    def list_types(**params)
      response = get_request("activity-types", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list_mine(**params)
      response = get_request("me/activities", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def get_last_seen(**params)
      response = get_request("me/activities/last_seen", params: params)
      build_object(response, Object)
    end

    def update_last_seen(**attributes)
      response = put_request("me/activities/last_seen", body: attributes)
      build_object(response, Object)
    end
  end
end
