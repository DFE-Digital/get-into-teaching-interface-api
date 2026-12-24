# Get into teaching interface api

Replace this with a description of what this service does and who it's for.

## Live environments

| Name       | URL                                                                  | Description                                                           | AKS namespace    |
| ---------- | -------------------------------------------------------------------- | --------------------------------------------------------------------- | ---------------- |
| QA         | [qa](https://get-into-teaching-interface-api-qa.test.teacherservices.cloud)           | For internal use by DfE for testing. Automatically deployed from main | `git-test`         |


## Create API Tokens

You'll need to open a rails console in the azure instance and create your APIToken.

```mermaid
erDiagram
    Integration ||--o{ APIToken : has_many

    Integration {
        string name
    }
    APIToken {
        foreign_key integration_id
        string role "get-into-teaching, apply, admin (One APIToken has one role)"
    }
```

```ruby
integration = Integration.find_by(name: "Your integration")
APIToken.create_with_random_token!(integration:, role: :get_into_teaching)
```

## Switching CRM integration

Requests go through one of two CRM adapters, chosen by the `new_integration` feature flag:

| Flag | Adapter | Auth | Base URL |
|---|---|---|---|
| off or missing (default) | `CRM::Adapters::GetIntoTeachingLegacy` | API token's CRM key | `GET_INTO_TEACHING_LEGACY_BASE_URL` |
| on | `CRM::Adapters::GetIntoTeaching` | Entra ID token (`AZURE_TENANT_ID`, `CLIENT_ID`, `CLIENT_SECRET`, `CRM_SCOPE`) | `GET_INTO_TEACHING_BASE_URL` |

Switch it from a rails console. The change applies from the next request, and cached responses are kept separately for each adapter:

```ruby
Feature.find_or_create_by!(name: "new_integration").update!(active: true)  # new integration
Feature.find_by!(name: "new_integration").update!(active: false)           # back to legacy
```

## Getting started

### Prerequisites

Make sure you have the following installed:

- [asdf](https://asdf-vm.com/) with Ruby and Node plugins
- [Postgres](https://www.postgresql.org/)

The required versions are:
- Ruby: 4.0.10 (see `.ruby-version`)
- Node: 24.15.0 (see `package.json` under `engines.node`)
- Yarn: 4.14.1 (see `package.json` under `packageManager`)

### Setup

```bash
# Clone the repository
git clone <repository-url>
cd get_into_teaching_interface_api

# Install Ruby and Node versions
asdf install

# Setup the application
bin/setup
```

`bin/setup` will install gems, install JavaScript packages, set up the database, and start the Rails development server. See the script to understand what it runs.

## Running the application locally

```bash
# Start the development server
bin/setup

# Run tests and linters
bin/ci
```

See `bin/setup` and `bin/ci` scripts to understand what gets run each time.

## Making changes

After pulling changes from your branch:

```bash
bin/setup
```

This will update gems, JavaScript packages, run any pending migrations, and start the dev server.

### Linting

To run the linters:

```bash
bin/rubocop
```

Autofix linting errors:

```bash
bin/rubocop --autocorrect-all
```
### Intellisense

[solargraph](https://github.com/castwide/solargraph) is bundled as part of the
development dependencies. You need to [set it up for your
editor](https://github.com/castwide/solargraph#using-solargraph), and then run
this command to index your local bundle (re-run if/when we install new
dependencies and you want completion):

```sh
bundle exec yard gems
```

You'll also need to configure your editor's `solargraph` plugin to
`useBundler`:

```diff
+  "solargraph.useBundler": true,
```
## How the application works

We keep track of architecture decisions in [Architecture Decision Records
(ADRs)](/adr/).

We use `rladr` to generate the boilerplate for new records:

```bash
bundle exec rladr new title
```
