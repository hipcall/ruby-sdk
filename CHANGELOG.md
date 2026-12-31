# Changelog

## v3.1.2

- Publish the gem to RubyGems automatically when a version tag is pushed (Trusted Publishing).
- Fix `changelog_uri` in the gemspec (`master` → `main`).
- Add tests for the remaining endpoints and for API error handling; measure coverage with SimpleCov.
- Update the .NET SDK link in the README.

> v3.1.0 was tagged on GitHub but never published to RubyGems, and v3.1.1 was skipped. This release is the first on RubyGems since v3.0.0 and includes all v3.1.0 changes below.

## v3.1.0

- Add full Hipcall OpenAPI v3 endpoint coverage (215 endpoints across all resources).
- Add Minitest suite covering all newly added endpoints.
- Update README with Documentation & MCP links and standardized All Hipcall Libraries.

## v3.0.0

- Start support new Hipcall API.
- Change `Cdr` resource name to `Call`

## v2.3.0

- Add tags to Contact 
- Remove tags from Contact.
- Add tags to Company 
- Remove tags from Company.

## v2.2.0

### Features

- Add extension resource
- Add team resource
- Add greeting resource

## v2.1.0

### Features

- Add comment resource

## v2.0.0

### Refactor

- Hipcall module name changed to HipcallSdk.

## v1.0.0

### Features

- Add cdr resource
- Add number resource
- Add task resource
- Add user resource
