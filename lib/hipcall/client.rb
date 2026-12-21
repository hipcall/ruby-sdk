require "faraday"
require "faraday_middleware"

module HipcallSdk
	class Client
		attr_reader :api_key, :version, :base_url, :adapter

		def initialize(api_key:, version: "v3", base_url: "https://use.hipcall.com/api/", adapter: Faraday.default_adapter, stubs: nil)
			@api_key = api_key
			@version = version
			@base_url = base_url
			@adapter = adapter
			@stubs = stubs
		end

		def connection
			@connection ||= Faraday.new (base_url + version) do |connection|
				connection.request :authorization, :Bearer, api_key
				connection.request :json, :accept => 'application/json'
				connection.response :json, content_type: "application/json"
				connection.adapter adapter, @stubs
			end
		end

		def calls
			CallResource.new(self)
		end

		def companies
			CompanyResource.new(self)
		end

		def contacts
			ContactResource.new(self)
		end

		def extensions
			ExtensionResource.new(self)
		end

		def greetings
			GreetingResource.new(self)
		end

		def numbers
			NumberResource.new(self)
		end

		def tasks
			TaskResource.new(self)
		end

		def teams
			TeamResource.new(self)
		end

		def users
			UserResource.new(self)
		end
	
		def brands
			BrandResource.new(self)
		end

		def profile
			ProfileResource.new(self)
		end

		def sip_tokens
			SipTokenResource.new(self)
		end

		def push_tokens
			PushTokenResource.new(self)
		end

		def mobile_devices
			MobileDeviceResource.new(self)
		end

		def app_installations
			AppInstallationResource.new(self)
		end

		def activities
			ActivityResource.new(self)
		end

		def attribution
			AttributionResource.new(self)
		end

		def contact_center
			ContactCenterResource.new(self)
		end

		def ideas
			IdeaResource.new(self)
		end

		def inboxes
			InboxResource.new(self)
		end

		def conversations
			ConversationResource.new(self)
		end

		def knowledge_base
			KnowledgeBaseResource.new(self)
		end

		def media
			MediaResource.new(self)
		end

		def procedures
			ProcedureResource.new(self)
		end

		def voicemails
			VoicemailResource.new(self)
		end

		def sip_connections
			SipConnectionResource.new(self)
		end

		def speed_dials
			SpeedDialResource.new(self)
		end

		def dispositions
			DispositionResource.new(self)
		end

		def tags
			TagResource.new(self)
		end

		def deals
			DealResource.new(self)
		end

		def sales
			SalesResource.new(self)
		end

		def webhooks
			WebhookResource.new(self)
		end
end
end