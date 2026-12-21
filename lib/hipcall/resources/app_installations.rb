# frozen_string_literal: true

module HipcallSdk
  class AppInstallationResource < Resource
    def update_settings(installation_uuid:, **attributes)
      response = put_request("app-installations/#{encode_segment(installation_uuid)}/settings", body: attributes)
      build_object(response, Object)
    end
  end
end
