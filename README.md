# README

# Current Version 1.1  <br> 

# Updates: <br> 
- Deployment in test at AWS Lightsail
- Copilot agents
- 
- 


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
