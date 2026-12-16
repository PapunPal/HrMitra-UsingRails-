# HR Mitra

HR Mitra is a Ruby on Rails application for managing employee profiles and their associated documents. User authentication is provided by Devise, and uploaded files are stored using Active Storage.

The current implemented scope is an employee directory and document management. The dashboard artwork and figures on the home page are illustrative; attendance, payroll, hiring, and performance workflows are not implemented.

## Features

- User registration, sign-in, email confirmation, and password recovery
- Create, view, update, and delete employee records
- Store employee contact, location, job title, and employment information
- Create and manage documents associated with employees
- Attach and download document files
- About, contact, privacy policy, and terms pages

## Requirements

- Ruby 4.0.6 (see `.ruby-version`)
- Bundler
- SQLite 3 (the Gemfile requires the `sqlite3` gem version 2.1 or later)

The project uses Rails Import Maps for JavaScript, so Node.js is not required for normal development.

## Getting started

From the project directory, install dependencies, prepare the database, and start the Rails server:

```powershell
bundle install
bin/rails db:prepare
bin/rails server
```

Open [http://localhost:3000](http://localhost:3000). Application pages require a signed-in user. Register an account and confirm its email before signing in. Configure Action Mailer with a working email service to receive confirmation and password-reset messages.

To insert the sample employee defined in `db/seeds.rb`, run:

```powershell
bin/rails db:seed
```

The seed creates a sample employee and is not idempotent; avoid running it repeatedly on the same database.

## Useful commands

```powershell
bin/rails console
bin/rails test
bin/rails db:migrate
bin/rubocop
bin/brakeman
bin/bundler-audit
bin/importmap audit
```

## Data and credentials

Development and test databases are stored under `storage/`. Active Storage uses local disk storage by default. Keep production database files and uploaded HR documents on persistent storage and protect them as sensitive data.

Rails encrypted credentials are stored in `config/credentials.yml.enc`. The decryption key (`config/master.key` or `RAILS_MASTER_KEY`) must remain private and must never be committed. Do not commit environment files, local databases, logs, or uploaded files.

## Deployment

The included `Dockerfile` is intended for production builds. Build the image with:

```powershell
docker build -t hr-mitra .
```

Provide `RAILS_MASTER_KEY` securely when running the container, and configure persistent storage for the SQLite database and uploaded files. Do not put secret values in the Docker image or source control.
