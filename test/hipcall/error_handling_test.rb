# frozen_string_literal: true

require "test_helper"

class ErrorHandlingTest < Minitest::Test
  JSON_HEADERS = {"Content-Type" => "application/json"}.freeze

  [400, 401, 403, 404, 419, 422, 429, 500].each do |status|
    define_method("test_raises_error_on_#{status}") do
      body = {errors: "status #{status}"}.to_json
      stub = stub_request("users", response: [status, JSON_HEADERS, body])
      client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)

      error = assert_raises(HipcallSdk::Error) { client.users.list }
      assert_equal "status #{status}", error.message
    end
  end

  def test_error_message_falls_back_to_raw_body_when_not_json
    stub = stub_request("users", response: [500, {"Content-Type" => "text/plain"}, "Internal Server Error"])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)

    error = assert_raises(HipcallSdk::Error) { client.users.list }
    assert_equal "Internal Server Error", error.message
  end

  def test_raises_error_on_write_requests
    body = {name: "x"}
    stub = stub_request("tasks", method: :post, body: body, response: [422, JSON_HEADERS, {errors: "invalid"}.to_json])
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)

    error = assert_raises(HipcallSdk::Error) { client.tasks.create(**body) }
    assert_equal "invalid", error.message
  end
end
