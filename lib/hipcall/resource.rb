require "cgi"

module HipcallSdk
	class Resource
		attr_reader :client

		def initialize(client)
			@client = client
		end

		private

		def get_request(url, params: {}, headers: {})
			handle_response client.connection.get(url, params, headers)
		end

		def post_request(url, body: {}, headers: {})
			handle_response client.connection.post(url, body, headers)
		end

		def patch_request(url, body: {}, headers: {})
			handle_response client.connection.patch(url, body, headers)
		end

		def put_request(url, body: {}, headers: {})
			handle_response client.connection.put(url, body, headers)
		end

		def delete_request(url, params: {}, headers: {})
			handle_response client.connection.delete(url, params, headers)
		end

		def encode_segment(value)
			CGI.escape(value.to_s).gsub("+", "%20")
		end

		def build_object(response, type = Object)
			body = response.body
			data = body.is_a?(Hash) ? (body.key?("data") ? body["data"] : body) : {}
			if data.is_a?(Array)
				Collection.new(data: data.map { |attrs| type.new(attrs) }, meta: body.is_a?(Hash) ? body["meta"] : nil)
			else
				type.new(data || {})
			end
		end

		def handle_response(response)
			message = response.body.is_a?(Hash) ? response.body["errors"] : response.body
			case response.status
			when 400
				raise Error, message
			when 401
				raise Error, message
			when 403
				raise Error, message
			when 404
				raise Error, message
			when 419
				raise Error, message
			when 422
				raise Error, message
			when 429
				raise Error, message
			when 500
				raise Error, message
			end

			response
		end
	end
end
