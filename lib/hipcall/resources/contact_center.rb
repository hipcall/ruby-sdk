# frozen_string_literal: true

module HipcallSdk
  class ContactCenterResource < Resource
    def lookup_by_phone(**params)
      response = get_request("lookup/by_phone", params: params)
      build_object(response, Object)
    end

    def lookup_by_email(**params)
      response = get_request("lookup/by_email", params: params)
      build_object(response, Object)
    end

    def lookup_by_linkedin(**params)
      response = get_request("lookup/by_linkedin", params: params)
      build_object(response, Object)
    end

    def lookup_by_website(**params)
      response = get_request("lookup/by_website", params: params)
      build_object(response, Object)
    end

    def list_sources(**params)
      response = get_request("sources", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list_sectors(**params)
      response = get_request("sectors", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list_life_cycles(**params)
      response = get_request("life-cycles", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list_employee_sizes(**params)
      response = get_request("employee-sizes", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def attributes(**params)
      response = get_request("contact-center/attributes", params: params)
      build_object(response, Object)
    end
  end
end
