# HR Mitra

HR Mitra is a Rails 8.1 employee and document management application with Devise authentication.

## Requirements

- Ruby 4.0.6
- Bundler
- SQLite 3
- Node.js is not required for normal development

## Setup

```powershell
bundle install
bin/rails db:prepare
bin/rails server
```

Open `http://localhost:3000`.

## Commands

```powershell
bin/rails console
bin/rails test
bin/rails db:migrate
bin/rubocop
```

## Main Features

- User registration and login with Devise
- Employee management
- Document management
- Active Storage file attachments

## Environment

Create a local environment file from the example, if one exists:

```powershell
Copy-Item .env.example .env
```

Never commit `.env`, `config/master.key`, databases, logs, uploaded files, or temporary files. Rails credentials remain under `config/credentials.yml.enc`.
