# frozen_string_literal: true

require "test_helper"

class AllOpenApiV3EndpointsTest < Minitest::Test
  def test_users_update
    body = { sample: true }
    stub = stub_request("users/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.users.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_users_replace
    body = { sample: true }
    stub = stub_request("users/42", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.users.replace(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_users_today_stats
    stub = stub_request("users/42/stats/today", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.users.today_stats(user_id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_brands_list
    stub = stub_request("brands", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.brands.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_brands_retrieve
    stub = stub_request("brands/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.brands.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_profile_retrieve
    stub = stub_request("profile", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.profile.retrieve
    refute_nil result
    assert_equal 1, result.id
  end

  def test_profile_today_stats
    stub = stub_request("profile/stats/today", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.profile.today_stats
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sip_tokens_create
    body = { sample: true }
    stub = stub_request("sip/token", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sip_tokens.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_push_tokens_create
    body = { sample: true }
    stub = stub_request("push/token", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.push_tokens.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_push_tokens_delete
    stub = stub_request("push/token", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.push_tokens.delete
    assert result
  end

  def test_mobile_devices_create
    body = { sample: true }
    stub = stub_request("mobile/devices", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.mobile_devices.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_mobile_devices_update
    body = { sample: true }
    stub = stub_request("mobile/devices/uuid-123", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.mobile_devices.update(device_id: "uuid-123", **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_mobile_devices_delete
    stub = stub_request("mobile/devices/uuid-123", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.mobile_devices.delete(device_id: "uuid-123")
    assert result
  end

  def test_app_installations_update_settings
    body = { sample: true }
    stub = stub_request("app-installations/uuid-123/settings", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.app_installations.update_settings(installation_uuid: "uuid-123", **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_activities_create
    body = { sample: true }
    stub = stub_request("activities", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.activities.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_activities_list_types
    stub = stub_request("activity-types", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.activities.list_types
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_activities_list_mine
    stub = stub_request("me/activities", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.activities.list_mine
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_activities_get_last_seen
    stub = stub_request("me/activities/last_seen", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.activities.get_last_seen
    refute_nil result
    assert_equal 1, result.id
  end

  def test_activities_update_last_seen
    body = { sample: true }
    stub = stub_request("me/activities/last_seen", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.activities.update_last_seen(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_list_activities
    stub = stub_request("contacts/42/activities", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.list_activities(contact_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_companies_list_activities
    stub = stub_request("companies/42/activities", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.list_activities(company_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_deals_list_activities
    stub = stub_request("deals/42/activities", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.list_activities(deal_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_attribution_create
    body = { sample: true }
    stub = stub_request("attribution", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.attribution.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_list
    stub = stub_request("contacts", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contacts_create
    body = { sample: true }
    stub = stub_request("contacts", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_retrieve
    stub = stub_request("contacts/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_update
    body = { sample: true }
    stub = stub_request("contacts/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_replace
    body = { sample: true }
    stub = stub_request("contacts/42", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.replace(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_assign
    body = { sample: true }
    stub = stub_request("contacts/42/assign", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.assign(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_retrieve_by_external_id
    stub = stub_request("contacts/by-external-id/ext-123", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.retrieve_by_external_id(external_id: "ext-123")
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_custom_fields
    stub = stub_request("contacts/custom-fields", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.custom_fields
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contacts_list_consents
    stub = stub_request("contacts/42/consent", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.list_consents(contact_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contacts_create_consent
    body = { sample: true }
    stub = stub_request("contacts/42/consent", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.create_consent(contact_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_list_tags
    stub = stub_request("contacts/42/tags", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.list_tags(contact_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contacts_list_comments
    stub = stub_request("contacts/42/comments", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.list_comments(contact_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contacts_create_phones
    body = { sample: true }
    stub = stub_request("contacts/42/phones", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.create_phones(contact_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_delete_phone
    stub = stub_request("contacts/42/phones/%2B905301234567", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.delete_phone(contact_id: 42, number: "+905301234567")
    assert result
  end

  def test_contacts_create_emails
    body = { sample: true }
    stub = stub_request("contacts/42/emails", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.create_emails(contact_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contacts_delete_email
    stub = stub_request("contacts/42/emails/user%40example.com", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contacts.delete_email(contact_id: 42, email: "user@example.com")
    assert result
  end

  def test_companies_list
    stub = stub_request("companies", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_companies_create
    body = { sample: true }
    stub = stub_request("companies", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_retrieve
    stub = stub_request("companies/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_update
    body = { sample: true }
    stub = stub_request("companies/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_replace
    body = { sample: true }
    stub = stub_request("companies/42", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.replace(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_assign
    body = { sample: true }
    stub = stub_request("companies/42/assign", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.assign(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_retrieve_by_external_id
    stub = stub_request("companies/by-external-id/ext-123", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.retrieve_by_external_id(external_id: "ext-123")
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_custom_fields
    stub = stub_request("companies/custom-fields", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.custom_fields
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_companies_list_tags
    stub = stub_request("companies/42/tags", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.list_tags(company_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_companies_list_comments
    stub = stub_request("companies/42/comments", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.list_comments(company_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_companies_create_phones
    body = { sample: true }
    stub = stub_request("companies/42/phones", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.create_phones(company_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_delete_phone
    stub = stub_request("companies/42/phones/%2B905301234567", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.delete_phone(company_id: 42, number: "+905301234567")
    assert result
  end

  def test_companies_create_emails
    body = { sample: true }
    stub = stub_request("companies/42/emails", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.create_emails(company_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_companies_delete_email
    stub = stub_request("companies/42/emails/user%40example.com", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.companies.delete_email(company_id: 42, email: "user@example.com")
    assert result
  end

  def test_contact_center_lookup_by_phone
    stub = stub_request("lookup/by_phone", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.lookup_by_phone
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contact_center_lookup_by_email
    stub = stub_request("lookup/by_email", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.lookup_by_email
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contact_center_lookup_by_linkedin
    stub = stub_request("lookup/by_linkedin", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.lookup_by_linkedin
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contact_center_lookup_by_website
    stub = stub_request("lookup/by_website", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.lookup_by_website
    refute_nil result
    assert_equal 1, result.id
  end

  def test_contact_center_list_sources
    stub = stub_request("sources", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.list_sources
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contact_center_list_sectors
    stub = stub_request("sectors", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.list_sectors
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contact_center_list_life_cycles
    stub = stub_request("life-cycles", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.list_life_cycles
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contact_center_list_employee_sizes
    stub = stub_request("employee-sizes", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.list_employee_sizes
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_contact_center_attributes
    stub = stub_request("contact-center/attributes", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.contact_center.attributes
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_list
    stub = stub_request("ideas", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_ideas_create
    body = { sample: true }
    stub = stub_request("ideas", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_retrieve
    stub = stub_request("ideas/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_update
    body = { sample: true }
    stub = stub_request("ideas/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_vote
    body = { sample: true }
    stub = stub_request("ideas/42/votes", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.vote(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_create_comment
    body = { sample: true }
    stub = stub_request("ideas/42/comments", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.create_comment(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_set_status
    body = { sample: true }
    stub = stub_request("ideas/42/status", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.set_status(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_merge
    body = { sample: true }
    stub = stub_request("ideas/42/merge", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.merge(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_link_ticket
    body = { sample: true }
    stub = stub_request("ideas/42/tickets", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.link_ticket(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_unlink_ticket
    stub = stub_request("ideas/42/tickets/42", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.unlink_ticket(id: 42, ticket_id: 42)
    assert result
  end

  def test_ideas_list_announcements
    stub = stub_request("idea-announcements", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.list_announcements
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_ideas_create_announcement
    body = { sample: true }
    stub = stub_request("idea-announcements", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.create_announcement(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_ideas_publish_announcement
    body = { sample: true }
    stub = stub_request("idea-announcements/42/publish", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.ideas.publish_announcement(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_inboxes_list
    stub = stub_request("inbox", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.inboxes.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_inboxes_retrieve
    stub = stub_request("inbox/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.inboxes.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_inboxes_update
    body = { sample: true }
    stub = stub_request("inbox/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.inboxes.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_inboxes_replace
    body = { sample: true }
    stub = stub_request("inbox/42", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.inboxes.replace(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_inboxes_send_template_message
    body = { sample: true }
    stub = stub_request("inbox/42/messages/template", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.inboxes.send_template_message(inbox_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_inboxes_retrieve_template_message
    stub = stub_request("inbox/42/messages/template/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.inboxes.retrieve_template_message(inbox_id: 42, id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_conversations_list
    stub = stub_request("conversations", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.conversations.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_conversations_retrieve
    stub = stub_request("conversations/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.conversations.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_conversations_update
    body = { sample: true }
    stub = stub_request("conversations/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.conversations.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_conversations_replace
    body = { sample: true }
    stub = stub_request("conversations/42", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.conversations.replace(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_conversations_list_messages
    stub = stub_request("conversations/42/messages", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.conversations.list_messages(conversation_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_conversations_send_text_message
    body = { sample: true }
    stub = stub_request("conversations/42/messages/text", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.conversations.send_text_message(conversation_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_list_contents
    stub = stub_request("contents", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.list_contents
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_knowledge_base_retrieve_content
    stub = stub_request("contents/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.retrieve_content(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_list_categories
    stub = stub_request("contents/42/categories", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.list_categories(content_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_knowledge_base_create_category
    body = { sample: true }
    stub = stub_request("contents/42/categories", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.create_category(content_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_reorder_categories
    body = { sample: true }
    stub = stub_request("contents/42/categories/order", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.reorder_categories(content_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_update_category
    body = { sample: true }
    stub = stub_request("categories/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.update_category(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_reorder_category_articles
    body = { sample: true }
    stub = stub_request("categories/42/articles/order", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.reorder_category_articles(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_list_articles
    stub = stub_request("contents/42/articles", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.list_articles(content_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_knowledge_base_create_article
    body = { sample: true }
    stub = stub_request("contents/42/articles", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.create_article(content_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_upsert_article_by_key
    body = { sample: true }
    stub = stub_request("contents/42/articles/by-key/ext-123", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.upsert_article_by_key(content_id: 42, external_key: "ext-123", **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_find_article_text_matches
    body = { sample: true }
    stub = stub_request("contents/42/articles/text-matches", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.find_article_text_matches(content_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_retrieve_article
    stub = stub_request("articles/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.retrieve_article(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_update_article
    body = { sample: true }
    stub = stub_request("articles/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.update_article(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_publish_article
    body = { sample: true }
    stub = stub_request("articles/42/publish", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.publish_article(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_retrieve_article_working_copy
    stub = stub_request("articles/42/working-copy", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.retrieve_article_working_copy(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_update_article_working_copy
    body = { sample: true }
    stub = stub_request("articles/42/working-copy", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.update_article_working_copy(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_delete_article_working_copy
    stub = stub_request("articles/42/working-copy", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.delete_article_working_copy(id: 42)
    assert result
  end

  def test_knowledge_base_submit_article
    body = { sample: true }
    stub = stub_request("articles/42/submit", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.submit_article(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_knowledge_base_withdraw_article_submission
    stub = stub_request("articles/42/submit", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.knowledge_base.withdraw_article_submission(id: 42)
    assert result
  end

  def test_media_list
    stub = stub_request("media", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.media.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_media_create
    body = { sample: true }
    stub = stub_request("media", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.media.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_media_retrieve
    stub = stub_request("media/uuid-123", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.media.retrieve(uuid: "uuid-123")
    refute_nil result
    assert_equal 1, result.id
  end

  def test_media_list_usages
    stub = stub_request("media/uuid-123/usages", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.media.list_usages(uuid: "uuid-123")
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_procedures_list
    stub = stub_request("procedures", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.procedures.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_procedures_retrieve
    stub = stub_request("procedures/uuid-123", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.procedures.retrieve(uuid: "uuid-123")
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_retrieve_by_id
    stub = stub_request("calls/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.retrieve_by_id(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_create_announcement
    body = { sample: true }
    stub = stub_request("calls/announcement", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.create_announcement(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_list_cards
    stub = stub_request("calls/42/cards", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.list_cards(call_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_calls_create_card
    body = { sample: true }
    stub = stub_request("calls/42/cards", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.create_card(call_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_list_comments
    stub = stub_request("calls/42/comments", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.list_comments(call_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_calls_create_comment
    body = { sample: true }
    stub = stub_request("calls/42/comments", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.create_comment(call_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_list_tags
    stub = stub_request("calls/42/tags", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.list_tags(call_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_calls_create_tags
    body = { sample: true }
    stub = stub_request("calls/42/tags", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.create_tags(call_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_delete_tag
    stub = stub_request("calls/42/tags/42", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.delete_tag(call_id: 42, id: 42)
    assert result
  end

  def test_calls_get_disposition
    stub = stub_request("calls/42/disposition", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.get_disposition(call_id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_update_disposition
    body = { sample: true }
    stub = stub_request("calls/42/disposition", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.update_disposition(call_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_get_deal
    stub = stub_request("calls/42/deal", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.get_deal(call_id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_calls_update_deal
    body = { sample: true }
    stub = stub_request("calls/42/deal", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.calls.update_deal(call_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_dispositions_list
    stub = stub_request("dispositions", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.dispositions.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_extensions_call
    body = { sample: true }
    stub = stub_request("extensions/42/call", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.extensions.call(extension_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_users_call
    body = { sample: true }
    stub = stub_request("users/42/call", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.users.call(user_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_numbers_offerings
    stub = stub_request("numbers/offerings", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.numbers.offerings
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_voicemails_list
    stub = stub_request("voicemails", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.voicemails.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_voicemails_retrieve
    stub = stub_request("voicemails/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.voicemails.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sip_connections_list
    stub = stub_request("sip-connections", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sip_connections.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_sip_connections_create
    body = { sample: true }
    stub = stub_request("sip-connections", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sip_connections.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sip_connections_retrieve
    stub = stub_request("sip-connections/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sip_connections.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sip_connections_update
    body = { sample: true }
    stub = stub_request("sip-connections/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sip_connections.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sip_connections_reset_password
    body = { sample: true }
    stub = stub_request("sip-connections/42/reset-password", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sip_connections.reset_password(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_speed_dials_list
    stub = stub_request("speed-dials", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.speed_dials.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_speed_dials_create
    body = { sample: true }
    stub = stub_request("speed-dials", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.speed_dials.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_speed_dials_retrieve
    stub = stub_request("speed-dials/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.speed_dials.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_speed_dials_update
    body = { sample: true }
    stub = stub_request("speed-dials/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.speed_dials.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_tags_list
    stub = stub_request("tags", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tags.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_deals_list
    stub = stub_request("deals", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_deals_create
    body = { sample: true }
    stub = stub_request("deals", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_custom_fields
    stub = stub_request("deals/custom-fields", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.custom_fields
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_deals_retrieve
    stub = stub_request("deals/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_update
    body = { sample: true }
    stub = stub_request("deals/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_list_comments
    stub = stub_request("deals/42/comments", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.list_comments(deal_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_deals_create_comment
    body = { sample: true }
    stub = stub_request("deals/42/comments", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.create_comment(deal_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_set_stage
    body = { sample: true }
    stub = stub_request("deals/42/stage", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.set_stage(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_mark_won
    body = { sample: true }
    stub = stub_request("deals/42/won", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.mark_won(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_mark_lost
    body = { sample: true }
    stub = stub_request("deals/42/lost", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.mark_lost(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_reopen
    body = { sample: true }
    stub = stub_request("deals/42/reopen", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.reopen(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_set_line_items
    body = { sample: true }
    stub = stub_request("deals/42/line-items", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.set_line_items(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_end_line_item_early
    body = { sample: true }
    stub = stub_request("deals/42/line-items/42/end-early", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.end_line_item_early(id: 42, line_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_cancel_line_item_early_end
    body = { sample: true }
    stub = stub_request("deals/42/line-items/42/end-early/cancel", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.cancel_line_item_early_end(id: 42, line_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_end_deal
    body = { sample: true }
    stub = stub_request("deals/42/end", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.end_deal(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_update_deal_end
    body = { sample: true }
    stub = stub_request("deals/42/end", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.update_deal_end(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_remove_deal_end
    body = { sample: true }
    stub = stub_request("deals/42/end/remove", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.remove_deal_end(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_set_payment_terms
    body = { sample: true }
    stub = stub_request("deals/42/payment-terms", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.set_payment_terms(deal_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_set_automatic_actions
    body = { sample: true }
    stub = stub_request("deals/42/automatic-actions", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.set_automatic_actions(deal_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_list_payments
    stub = stub_request("deals/42/payments", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.list_payments(deal_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_deals_create_payment
    body = { sample: true }
    stub = stub_request("deals/42/payments", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.create_payment(deal_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_refund_payment
    body = { sample: true }
    stub = stub_request("deals/42/payments/42/refunds", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.refund_payment(deal_id: 42, id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_decide_payment_refund
    body = { sample: true }
    stub = stub_request("deals/42/payments/42/refunds/42/service", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.decide_payment_refund(deal_id: 42, payment_id: 42, id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_void_payment
    body = { sample: true }
    stub = stub_request("deals/42/payments/42/void", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.void_payment(deal_id: 42, id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_list_payment_schedule
    stub = stub_request("deals/42/payment-schedule", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.list_payment_schedule(deal_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_deals_update_payment_schedule
    body = { sample: true }
    stub = stub_request("deals/42/payment-schedule/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.update_payment_schedule(deal_id: 42, id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_fulfill_payment_schedule
    body = { sample: true }
    stub = stub_request("deals/42/payment-schedule/42/fulfillments", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.fulfill_payment_schedule(deal_id: 42, id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_deals_set_payment_schedule_prior_answer
    body = { sample: true }
    stub = stub_request("deals/42/payment-schedule/prior-answer", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.deals.set_payment_schedule_prior_answer(deal_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sales_list_payments
    stub = stub_request("payments", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sales.list_payments
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_sales_fulfill_payment
    body = { sample: true }
    stub = stub_request("payments/42/fulfillments", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sales.fulfill_payment(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sales_list_pipelines
    stub = stub_request("pipelines", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sales.list_pipelines
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_sales_list_products
    stub = stub_request("products", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sales.list_products
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_sales_retrieve_product
    stub = stub_request("products/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sales.retrieve_product(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_sales_list_product_categories
    stub = stub_request("product-categories", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sales.list_product_categories
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_sales_create_customer_portal_session
    body = { sample: true }
    stub = stub_request("customer_portal_sessions", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.sales.create_customer_portal_session(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_tasks_update
    body = { sample: true }
    stub = stub_request("tasks/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tasks.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_tasks_replace
    body = { sample: true }
    stub = stub_request("tasks/42", method: :put, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tasks.replace(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_tasks_list_tags
    stub = stub_request("tasks/42/tags", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tasks.list_tags(task_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_tasks_create_tags
    body = { sample: true }
    stub = stub_request("tasks/42/tags", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tasks.create_tags(task_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_tasks_delete_tag
    stub = stub_request("tasks/42/tags/42", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tasks.delete_tag(task_id: 42, id: 42)
    assert result
  end

  def test_tasks_list_comments
    stub = stub_request("tasks/42/comments", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tasks.list_comments(task_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_tasks_create_comment
    body = { sample: true }
    stub = stub_request("tasks/42/comments", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.tasks.create_comment(task_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_list
    stub = stub_request("webhooks", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.list
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_webhooks_create
    body = { sample: true }
    stub = stub_request("webhooks", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.create(**body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_retrieve
    stub = stub_request("webhooks/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.retrieve(id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_update
    body = { sample: true }
    stub = stub_request("webhooks/42", method: :patch, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.update(id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_delete
    stub = stub_request("webhooks/42", method: :delete, response: [200, { "Content-Type" => "application/json" }, '{}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.delete(id: 42)
    assert result
  end

  def test_webhooks_rotate_secret
    body = { sample: true }
    stub = stub_request("webhooks/42/rotate-secret", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.rotate_secret(webhook_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_send_test
    body = { sample: true }
    stub = stub_request("webhooks/42/test", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.send_test(webhook_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_list_deliveries
    stub = stub_request("webhooks/42/deliveries", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.list_deliveries(webhook_id: 42)
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end

  def test_webhooks_retrieve_delivery
    stub = stub_request("webhooks/42/deliveries/42", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.retrieve_delivery(webhook_id: 42, delivery_id: 42)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_resend_delivery
    body = { sample: true }
    stub = stub_request("webhooks/42/deliveries/42/resend", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.resend_delivery(webhook_id: 42, delivery_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_resend_failed_deliveries
    body = { sample: true }
    stub = stub_request("webhooks/42/resend-failed", method: :post, body: body, response: [200, { "Content-Type" => "application/json" }, '{"data":{"id":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.resend_failed_deliveries(webhook_id: 42, **body)
    refute_nil result
    assert_equal 1, result.id
  end

  def test_webhooks_list_event_types
    stub = stub_request("webhook-event-types", method: :get, response: [200, { "Content-Type" => "application/json" }, '{"data":[{"id":1}],"meta":{"total":1}}'])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    result = client.webhooks.list_event_types
    assert_equal HipcallSdk::Collection, result.class
    assert_equal 1, result.data.length
  end
end
