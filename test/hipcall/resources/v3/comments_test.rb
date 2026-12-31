# frozen_string_literal: true

require "test_helper"

class CommentsResourceTest < Minitest::Test
  def test_company_create_comment
    body = {content: "**bla** bold"}
    stub = stub_request("companies/7/comments", method: :post, body: body, response: stub_response(fixture: "comments/create", status: 201))
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    comment = client.companies.create_comment(company_id: 7, **body)

    assert_equal HipcallSdk::Comment, comment.class
    assert_equal 8, comment.id
    assert_equal "**bla** bold", comment.content
  end

  def test_contact_create_comment
    body = {content: "**bla** bold"}
    stub = stub_request("contacts/7/comments", method: :post, body: body, response: stub_response(fixture: "comments/create", status: 201))
    client = HipcallSdk::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    comment = client.contacts.create_comment(contact_id: 7, **body)

    assert_equal HipcallSdk::Comment, comment.class
    assert_equal 8, comment.id
    assert_equal "contact", comment.commentable_type
  end
end
