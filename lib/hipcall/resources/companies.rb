module HipcallSdk
	class CompanyResource < Resource
    def create_tags(company_id:, **attributes)
      response = post_request("companies/#{company_id}/tags", body: attributes)
			Collection.from_response(response, key: "data", type: Tag)
    end
    
    def delete_tags(company_id:, tag_id:)
      delete_request("companies/#{company_id}/tags/#{tag_id}")
    end

    def create_comment(company_id:, **attributes)
      response = post_request("companies/#{company_id}/comments", body: attributes)
      Comment.new response.body.dig("data")
    end
	
    def list_activities(company_id:, **params)
      response = get_request("companies/#{encode_segment(company_id)}/activities", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list(**params)
      response = get_request("companies", params: params)
      Collection.from_response(response, key: "data", type: Company)
    end

    def create(**attributes)
      response = post_request("companies", body: attributes)
      build_object(response, Company)
    end

    def retrieve(id:, **params)
      response = get_request("companies/#{encode_segment(id)}", params: params)
      build_object(response, Company)
    end

    def update(id:, **attributes)
      response = patch_request("companies/#{encode_segment(id)}", body: attributes)
      build_object(response, Company)
    end

    def replace(id:, **attributes)
      response = put_request("companies/#{encode_segment(id)}", body: attributes)
      build_object(response, Company)
    end

    def assign(id:, **attributes)
      response = patch_request("companies/#{encode_segment(id)}/assign", body: attributes)
      build_object(response, Company)
    end

    def retrieve_by_external_id(external_id:, **params)
      response = get_request("companies/by-external-id/#{encode_segment(external_id)}", params: params)
      build_object(response, Company)
    end

    def custom_fields(**params)
      response = get_request("companies/custom-fields", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list_tags(company_id:, **params)
      response = get_request("companies/#{encode_segment(company_id)}/tags", params: params)
      Collection.from_response(response, key: "data", type: Tag)
    end

    def list_comments(company_id:, **params)
      response = get_request("companies/#{encode_segment(company_id)}/comments", params: params)
      Collection.from_response(response, key: "data", type: Comment)
    end

    def create_phones(company_id:, **attributes)
      response = post_request("companies/#{encode_segment(company_id)}/phones", body: attributes)
      build_object(response, Object)
    end

    def delete_phone(company_id:, number:, **params)
      delete_request("companies/#{encode_segment(company_id)}/phones/#{encode_segment(number)}", params: params)
    end

    def create_emails(company_id:, **attributes)
      response = post_request("companies/#{encode_segment(company_id)}/emails", body: attributes)
      build_object(response, Object)
    end

    def delete_email(company_id:, email:, **params)
      delete_request("companies/#{encode_segment(company_id)}/emails/#{encode_segment(email)}", params: params)
    end
end
end
