# README

# Current Version 1.0  <br> 

# Updates: <br> 
- UI improved <br>
- Search button for songs <br>
- User settings updates <br>
- Like buttons added <br>
- Followability <br>
- Comments section updated <br>
- File uploads  <br>
- Total data uploaded added <br>
- Song and post form updated <br>
- Bug fixes <br>
- Tests cases added (see branch test)



# OFFICIAL LAUNCH - MAY 28th # <br>

## Run locally

Requirements: Ruby 3.3.14, PostgreSQL, Node.js, and Yarn 1.22.

```sh
bundle install
yarn install --frozen-lockfile
bin/rails db:prepare
bin/rails server
```

PostgreSQL must be available on `localhost` with the credentials in
`config/database.yml` (`postgres` / `test`).
