module HipcallSdk
	class TaskResource < Resource
		def list(**params)
			response = get_request("tasks", params: params)
			Collection.from_response(response, key: "data", type: Task)
		end

		def retrieve(task_id:)
			Task.new get_request("tasks/#{task_id}").body.dig("data")
		end

		def create(**attributes)
			Task.new post_request("tasks", body: attributes).body.dig("data")
		end
	
    def update(id:, **attributes)
      response = patch_request("tasks/#{encode_segment(id)}", body: attributes)
      build_object(response, Task)
    end

    def replace(id:, **attributes)
      response = put_request("tasks/#{encode_segment(id)}", body: attributes)
      build_object(response, Task)
    end

    def list_tags(task_id:, **params)
      response = get_request("tasks/#{encode_segment(task_id)}/tags", params: params)
      Collection.from_response(response, key: "data", type: Tag)
    end

    def create_tags(task_id:, **attributes)
      response = post_request("tasks/#{encode_segment(task_id)}/tags", body: attributes)
      build_object(response, Tag)
    end

    def delete_tag(task_id:, id:, **params)
      delete_request("tasks/#{encode_segment(task_id)}/tags/#{encode_segment(id)}", params: params)
    end

    def list_comments(task_id:, **params)
      response = get_request("tasks/#{encode_segment(task_id)}/comments", params: params)
      Collection.from_response(response, key: "data", type: Comment)
    end

    def create_comment(task_id:, **attributes)
      response = post_request("tasks/#{encode_segment(task_id)}/comments", body: attributes)
      build_object(response, Comment)
    end
end
end
