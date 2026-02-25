# !bin/bash

concurrently 'rails server' 'bundle exec sidekiq -C config/sidekiq.yml'