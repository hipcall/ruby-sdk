# frozen_string_literal: true

module HipcallSdk
  class ProfileResource < Resource
    def retrieve(**params)
      response = get_request("profile", params: params)
      build_object(response, Object)
    end

    def today_stats(**params)
      response = get_request("profile/stats/today", params: params)
      build_object(response, Object)
    end
  end
end
