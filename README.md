# travel-log-accounts

A travel log with accounts: a journal of trips already taken, kept by several travelers. Every
traveler sees the same list of places. An entry belongs to the traveler who wrote it, and nobody
else can see it, change it, or add to it.

That is what the app is supposed to be. It isn't there yet, and you are taking it over as it
stands:

- Sign-up, login and logout work.
- **Passwords are stored exactly as they were typed.** Anyone who can see the `users` table can
  read every one of them.
- **Entries have no owner.** Everyone sees every entry, and anyone can add one, logged in or
  not.
- **People already use it.** Four travelers have accounts, and there are five entries that
  nobody's name is on.

The app is live and those travelers are real. You can't empty the database and start over, and
you can't ask everyone to sign up again. The code you need to change is small. The rows that are
already there are the work.

## Getting started

1. On this repo's GitHub page, choose **Use this template**, then **Create a new repository**.
   Make the copy in your own account, name it `travel-log-accounts`, and choose **Private**.
   Then add the graders (see "Private, with collaborators" below).
2. On your copy, choose **Code**, then **Codespaces**, then **Create codespace on main**. The
   first start takes a few minutes: it installs the gems and the agent CLIs and creates the
   database with the travelers, places and entries the app already had.
3. In the terminal, start the app:

       bin/rails server

   Leave that terminal running; open a second one for everything else. When the Codespace
   offers to open port 3000 in the browser, take it (or find it later under **Ports**).
4. Log in as one of the travelers below, look at a place, add an entry, log out. Open **Data**
   from the home page and read the `users` table.

If the server isn't running, the browser shows "connection refused" or a 502. Start it again
with `bin/rails server`.

## The travelers who are already here

| Name | Email | Password |
|---|---|---|
| Ben Block | `ben@example.com` | `tacos123` |
| Maya Okafor | `maya@example.com` | `password123` |
| Luis Ortega | `luis@example.com` | `password123` |
| Priya Raman | `priya@example.com` | `kyoto-in-november` |

You can read their passwords here for the same reason anyone could read them in the database.
Use them to check your work: when you are done, each of these four still has to be able to get
in.

## The two stories

**1. No password is readable.**
As a traveler, I want my password stored so that nobody who sees the database can read it, and
I still want to log in with the password I already have.

- A new traveler's password is hashed before it is saved, and login checks against the hash.
- No row in `users` holds a password anyone can read, in any column. That includes the four
  travelers who were already there.
- Those four can still get in.

**2. My entries are mine.**
As a traveler, I want my entries to be mine alone, so that what I wrote stays private.

- A new entry belongs to the traveler who is logged in.
- A place's page shows the logged-in traveler's entries for that place and nobody else's.
  Logged out, it shows none, and there is no way to add one.
- That holds for someone who types an address or sends a form by hand, not only for someone who
  follows the links on the page.
- The five entries that were already there end up somewhere you chose on purpose.

The tables have the columns you need: `users` has `password` and `password_digest`, and
`entries` has `user_id`, the `id` of the traveler who wrote it. `user_id` is empty in every
entry today. Nothing in `db/` needs to change.

## The rows that are already there

Each story has a part that only touches new rows and a part about the rows the app already
has. The second part has no single right answer. It is a decision, and it is yours.

**The four travelers.** Their passwords are in the table as plain text. Some of the ways to
deal with that: change every row once, change each row the next time its traveler logs in, or
make everyone choose a new password. Each one costs something different. Pick one, and know
what it costs.

**The five entries.** Nothing in the data says who wrote them. They could go to one traveler,
be hidden from everyone, or something else. Pick one, and know who it is unfair to.

### Your fix has to work on a fresh copy

`scripts/create_data.rb` is the database as it stood the day you took over. It runs when a
Codespace is created, so everyone who opens your repo, a grader included, starts from those
same rows. **Leave that file exactly as it is.** Rewriting it so the travelers arrive with
hashed passwords, or the entries arrive with owners, is not a fix: the real rows never came
from that file.

A change you make by hand in your own database fixes nobody else's copy. So whatever you do
about the rows that are already there has to be one of these:

1. **A script** in `scripts/`, run once after the rows are loaded:

       bin/rails runner scripts/<your-script>.rb

2. **Something the app does** on its own, as travelers use it. Nothing extra to run.
3. **Steps a person runs on the server**, written out one at a time, exactly as they would be
   typed.

Say which in "What I decided" below. A grader will open a fresh copy, do what you wrote there
and nothing else, and then look at what the travelers can do and what the tables hold.

To try your own fix from the beginning, put the database back to the day you took over:

    bin/rails runner scripts/create_data.rb

## How you build it

By hand, with an agent, or some of each. That is up to you, and nothing is graded on which.
What is graded is what the app does, for new rows and for old ones, and what you decided.

Whichever way you work, check it the way a user would, and then the way someone who is not
supposed to get in would. Log in as Maya and look for Ben's entries. Log out and try the
addresses you used while you were logged in. Look at the `users` table when you think you are
done.

If you use an agent, `AGENTS.md` gives it the code rules for this repo
(`docs/code-style.md`) and tells it to leave `scripts/create_data.rb` alone. It does not tell
the agent about the rows that are already there, or what to do with them. Tests that pass tell
you about the rows the tests made, which are new ones.

## What I decided

Fill this in. Short is fine: a few sentences each, in your own words.

### The travelers who were already here

*What happens to their passwords, and when. Why this and not the other ways. Who, if anyone,
still has a readable password after your fix, and for how long.*

### The entries that were already here

*Who owns them now, or what happened to them. Why. Who that is unfair to.*

### How to apply my fix

*The script to run, or "nothing to run, it happens when ...", or the steps, one at a time.*

### The abuse story

*One sentence in this shape: "As another traveler, I want to ..., so that ...". Something a
person who is not supposed to see or change an entry would try. Then: what your app does when
they try it, and how you checked.*

## The data

`bin/rails runner scripts/show_data.rb` prints every table in the terminal, and `/data` shows
them in the browser. `bin/rails runner scripts/create_data.rb` deletes every traveler, place
and entry and loads the original rows again. `bin/reset-db` rebuilds the empty tables from
`db/migrate/` when the database is in a state you can't explain; load the rows again after it.

The tests in `test/` make their own rows and never see these. Run them with `bin/rails test`.
They cover the app as you received it; some will need to change as the app does.

Every conversation with an agent here is copied into `agent-log/`; leave that folder alone.

## Private, with collaborators

Your copy is private, so nobody can see it until you add them, the way you would on any real
project. When you click **Use this template**, choose **Private**. Then, on your new
repository's page on github.com:

1. **Settings** (the tab at the top), then **Collaborators** in the left bar. GitHub may ask
   for your password.
2. **Add people**. Type `bjblock`, pick it from the list, **Add to repository**.
3. Again for `mrjonesbot`, and again for `emplumb`.

All three show as pending until they accept, and that's fine. Already made your copy public?
**Settings**, scroll to the bottom, **Change visibility**, **Private**.

## Turning it in

Commit and sync your work to `main`, with "What I decided" filled in. The URL of your repo is
what you turn in.
