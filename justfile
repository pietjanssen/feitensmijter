set positional-arguments

# List available recipes
default:
    @just --list

# Build the Docker image
build-image:
    docker compose build

# Install dependencies from package-lock.json
install: build-image
    docker compose run --rm --no-deps app npm install

# Start the dev server on http://localhost:3000
start: install
    docker compose up app

# Stop and remove containers
down:
    docker compose down

# Type-check and create a production build in ./build
build: install
    docker compose run --rm --no-deps app npm run build

# Run the tests once
test: install
    docker compose run --rm --no-deps app npm test

# Run an arbitrary npm command, e.g. `just npm install lodash`
npm *args: build-image
    docker compose run --rm --no-deps app npm "$@"

# Open a shell in the container
shell: build-image
    docker compose run --rm --no-deps app bash

# Remove containers and the node_modules volume
clean:
    docker compose down -v
