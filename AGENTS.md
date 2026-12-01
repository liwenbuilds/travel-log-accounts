# AGENTS.md

Instructions for an AI agent working in this repo: a Rails app for learning how web apps are built, and how they tell their users apart.

## Rules

- Follow the code rules described in @docs/code-style.md. The rules may differ from Rails defaults, but always take priority.

- Follow common Rails conventions (e.g. REST) as long as they do not conflict with the specific code-style rules.

- Explain what you changed in plain English, file by file.

- Do not read, reference, or modify `agent-log/` (the record of this conversation, kept for graders).

- Do not modify:
  - `scripts/create_data.rb` (the rows the app already had; read it, never change it)
  - `app/controllers/data_controller.rb`, `app/models/database_table.rb`, `app/views/data/` (for data visibility only)

- Never run `git`, and never open a pull request. The person commits, publishes the branch and opens the pull request.

## Commands

- `bin/rails server` runs the app
- `bin/rails test` runs the tests
- `bin/rails runner <path>` runs a ruby file
- `bin/rails runner scripts/create_data.rb` puts the database back to the rows the app already had; always ask before running
- `bin/reset-db` deletes every row; always ask before running

## New work

- Write one integration test per sentence or item in a "Definition of done" list when one is given, named with the sentence word for word, in `test/integration/<resource>_page_test.rb`.
- A sentence that says something must not happen gets a test too: one that does the forbidden thing and proves it was refused.
- Logging in inside a test: `post("/login", :params => { "email" => ..., "password" => ... })` after creating the user, the way `app/controllers/sessions_controller.rb` expects it.
- Never modify or ignore the described new behavior without permission.
- Never modify the "done" list without permission. If a sentence/item is unclear or can't be tested, say so instead.
