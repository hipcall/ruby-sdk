# Hipcall

Welcome to your new gem! In this directory, you'll find the files 
you need to be able to package up your Ruby library into a gem. 
Put your Ruby code in the file `lib/hipcall`. To experiment with 
that code, run `bin/console` for an interactive prompt.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'hipcall'
```

And then execute:

    $ bundle install

Or install it yourself as:

    $ gem install hipcall

## Usage

```ruby
require "hipcall_sdk"

hipcall = HipcallSdk::Client.new(
    api_key: "YOUR TOKEN IS HERE", 
    version: "v3", 
    base_url: "https://use.hipcall.com/api/"
)
```

### Call resource

```ruby
# List
calls = hipcall.calls.list(limit: 10, offset: 0, sort: "started_at.asc,user_id.desc_nulls_last")

# Retrieve
year = 2022
mounth = 07
day = 07
call_uuid = "caedfd1b-25ec-447e-ad87-3b7eb3d358ea"
call = hipcall.calls.retrieve(year: year, mounth: mounth, day: day, call_uuid: call_uuid)
```

### Company resource

#### Add tags to company

```ruby
# Add tags to company
tags = hipcall.companies.create_tags(company_id: 1, tags: ["tag1", "tag2"]);
```

#### Remove a tag from company

```ruby
# Remove a tag from company
hipcall.companies.delete_tags(company_id: 1, tag_id: 1);
```

#### Add comment to company

```ruby
# Add tags to company
comment = hipcall.companies.create_tags(company_id: 4, content: "Hello world!");
```

### Contact resource

#### Add tags to contact

```ruby
# Add tags to contact
tags = hipcall.contacts.create_tags(contact_id: 1, tags: ["tag1", "tag2"]);
```

#### Remove a tag from contact

```ruby
# Remove a tag from contact
hipcall.contacts.delete_tags(contact_id: 1, tag_id: 1);
```

#### Add comment to contact

```ruby
# Add tags to contact
comment = hipcall.contacts.create_tags(contact_id: 4, content: "Hello world!");
```

### Extension resource

```ruby
# List
extensions = hipcall.extensions.list(limit: 10, offset: 0, sort: "id.asc")

# Retrieve
extension = hipcall.extensions.retrieve(extension_id: 1234)
```

### Greetings resource

```ruby
# List
greetings = hipcall.greetings.list(limit: 10, offset: 0, sort: "id.asc")

# Retrieve
greeting = hipcall.greetings.retrieve(greeting_id: 1)
```

### Number resource

```ruby
# List
numbers = hipcall.numbers.list(limit: 10, offset: 0, sort: "id.asc")

# Retrieve
number = hipcall.numbers.retrieve(number_id: 2)
```

### Task resource

```ruby
# List
tasks = hipcall.tasks.list(limit: 10, offset: 0, sort: "id.asc")

# Retrieve
task = hipcall.tasks.retrieve(task_id: 1)

# Create
new_task = hipcall.tasks.create(name: 'Lets email the contact')
```

### Team resource

```ruby
# List
teams = hipcall.teams.list(limit: 10, offset: 0, sort: "id.asc")

# Retrieve
team = hipcall.teams.retrieve(team_id: 1)
```

### User resource

```ruby
# List
users = hipcall.users.list(limit: 10, offset: 0, sort: "id.asc")

# Retrieve
user = hipcall.users.retrieve(user_id: 1)

# Update & Today Stats
hipcall.users.update(id: 1, name: "Jane Doe")
stats = hipcall.users.today_stats(user_id: 1)
```

### Supported OpenAPI v3 Resources (215 Endpoints)

In addition to the resources above, the client provides full OpenAPI v3 coverage across:

- **Account & Profile:** `hipcall.profile`, `hipcall.brands`, `hipcall.sip_tokens`, `hipcall.push_tokens`, `hipcall.mobile_devices`, `hipcall.app_installations`
- **Phone System:** `hipcall.calls` (cards, comments, tags, disposition, deal, announcement), `hipcall.extensions` (`call`), `hipcall.sip_connections`, `hipcall.speed_dials`, `hipcall.voicemails`, `hipcall.dispositions`, `hipcall.tags`, `hipcall.numbers` (`offerings`)
- **Contact Centre:** `hipcall.contacts` & `hipcall.companies` (CRUD, assign, external ID lookup, phones, emails, consents, custom fields, tags, comments, activities), `hipcall.contact_center` (lookups by phone/email/LinkedIn/website, sources, sectors, life cycles, employee sizes, attributes)
- **Sales:** `hipcall.deals` (CRUD, stage, won/lost/reopen, line items, end early, end deal, payment terms, automatic actions, payments, refunds, void, payment schedule, fulfillments, comments, activities), `hipcall.sales` (pipelines, products, product categories, payments, customer portal sessions)
- **Feedback:** `hipcall.ideas` (ideas CRUD, votes, comments, status, merge, ticket links, announcements & publish)
- **Inbox:** `hipcall.inboxes` (CRUD, template messages), `hipcall.conversations` (CRUD, messages, text messages)
- **Activities & Attribution:** `hipcall.activities` (create, activity types, my activities, last seen), `hipcall.attribution`
- **Knowledge Base, Media & Procedures:** `hipcall.knowledge_base` (contents, categories, articles, working copies, submissions, publish), `hipcall.media`, `hipcall.procedures`
- **Webhooks:** `hipcall.webhooks` (CRUD, rotate secret, test, deliveries, resend, resend failed, event types)
- **Tasks:** `hipcall.tasks` (CRUD, update, replace, tags, comments)

```ruby
# Examples with newly added resources
deals = hipcall.deals.list(limit: 10)
hipcall.deals.mark_won(id: 42)
ideas = hipcall.ideas.list(limit: 10)
hipcall.ideas.vote(id: 15)
webhooks = hipcall.webhooks.list
contents = hipcall.knowledge_base.list_contents
```

## Documentation & MCP

- **Hipcall Developers Knowledgebase (EN):** [https://developers.hipcall.com](https://developers.hipcall.com)
- **Hipcall Developers Knowledgebase (TR):** [https://developers.hipcall.com.tr](https://developers.hipcall.com.tr)
- **Connect Knowledgebase to AI via MCP (Claude, ChatGPT, Cursor, VS Code, etc.):**
  - **EN Guide:** [https://developers.hipcall.com/kb-mcp](https://developers.hipcall.com/kb-mcp) (MCP URL: `https://developers.hipcall.com/mcp`)
  - **TR Guide:** [https://developers.hipcall.com.tr/kb-mcp](https://developers.hipcall.com.tr/kb-mcp) (MCP URL: `https://developers.hipcall.com.tr/mcp`)

## All Hipcall Libraries

- [HipcallNodeSdk](https://github.com/hipcall/node_sdk) - Official Hipcall API Wrapper written in TypeScript/Node.js.
- [HipcallNodeWebrtcSdk](https://github.com/hipcall/node_webrtc_sdk) - Official Hipcall WebRTC & SIP JavaScript/TypeScript SDK.
- [HipcallPythonSdk](https://github.com/hipcall/python_sdk) - Official Hipcall API Wrapper written in Python.
- [HipcallDotnetSdk](https://github.com/hipcall/dotnet-sdk) - Official Hipcall API Wrapper written in C# / .NET.
- [HipcallSdk](https://github.com/hipcall/elixir_sdk) - Official Hipcall API Wrapper written in Elixir.
- [HipcallRubySdk](https://github.com/hipcall/ruby-sdk) - Official Hipcall API Wrapper written in Ruby.
- [HipcallPhpSdk](https://github.com/hipcall/php_sdk) - Official Hipcall API Wrapper written in PHP.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/hipcall/ruby-sdk .

### Some useful commands

```
rake test
rake build
sudo gem install --local pkg/hipcall-X.X.X.gem
gem push pkg/hipcall-x.x.x.gem
```

For local development

```ruby
require "hipcall_sdk"

hipcall = HipcallSdk::Client.new(
    api_key: "g2gDbQAAACQwMDZiYzA4Ni00OGI4LTRjMGItYjQxNy01MzAzNWFjZDVjOGFuBgBfEMd9jQFiAeNPSA.v4O0DvJ9IbzH_GOk6Uo4XpXPNpuM9GF4WvxqKmHB7Is", 
    version: "v3", 
    base_url: "http://localhost:4000/api/"
)
```
