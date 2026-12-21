module HipcallSdk
	class ContactResource < Resource
    def create_tags(contact_id:, **attributes)
      response = post_request("contacts/#{contact_id}/tags", body: attributes)
			Collection.from_response(response, key: "data", type: Tag)
    end
    
    def delete_tags(contact_id:, tag_id:)
      delete_request("contacts/#{contact_id}/tags/#{tag_id}")
    end

    def create_comment(contact_id:, **attributes)
      response = post_request("contacts/#{contact_id}/comments", body: attributes)
      Comment.new response.body.dig("data")
    end
	
    def list_activities(contact_id:, **params)
      response = get_request("contacts/#{encode_segment(contact_id)}/activities", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list(**params)
      response = get_request("contacts", params: params)
      Collection.from_response(response, key: "data", type: Contact)
    end

    def create(**attributes)
      response = post_request("contacts", body: attributes)
      build_object(response, Contact)
    end

    def retrieve(id:, **params)
      response = get_request("contacts/#{encode_segment(id)}", params: params)
      build_object(response, Contact)
    end

    def update(id:, **attributes)
      response = patch_request("contacts/#{encode_segment(id)}", body: attributes)
      build_object(response, Contact)
    end

    def replace(id:, **attributes)
      response = put_request("contacts/#{encode_segment(id)}", body: attributes)
      build_object(response, Contact)
    end

    def assign(id:, **attributes)
      response = patch_request("contacts/#{encode_segment(id)}/assign", body: attributes)
      build_object(response, Contact)
    end

    def retrieve_by_external_id(external_id:, **params)
      response = get_request("contacts/by-external-id/#{encode_segment(external_id)}", params: params)
      build_object(response, Contact)
    end

    def custom_fields(**params)
      response = get_request("contacts/custom-fields", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def list_consents(contact_id:, **params)
      response = get_request("contacts/#{encode_segment(contact_id)}/consent", params: params)
      Collection.from_response(response, key: "data", type: Object)
    end

    def create_consent(contact_id:, **attributes)
      response = post_request("contacts/#{encode_segment(contact_id)}/consent", body: attributes)
      build_object(response, Object)
    end

    def list_tags(contact_id:, **params)
      response = get_request("contacts/#{encode_segment(contact_id)}/tags", params: params)
      Collection.from_response(response, key: "data", type: Tag)
    end

    def list_comments(contact_id:, **params)
      response = get_request("contacts/#{encode_segment(contact_id)}/comments", params: params)
      Collection.from_response(response, key: "data", type: Comment)
    end

    def create_phones(contact_id:, **attributes)
      response = post_request("contacts/#{encode_segment(contact_id)}/phones", body: attributes)
      build_object(response, Object)
    end

    def delete_phone(contact_id:, number:, **params)
      delete_request("contacts/#{encode_segment(contact_id)}/phones/#{encode_segment(number)}", params: params)
    end

    def create_emails(contact_id:, **attributes)
      response = post_request("contacts/#{encode_segment(contact_id)}/emails", body: attributes)
      build_object(response, Object)
    end

    def delete_email(contact_id:, email:, **params)
      delete_request("contacts/#{encode_segment(contact_id)}/emails/#{encode_segment(email)}", params: params)
    end
end
end
