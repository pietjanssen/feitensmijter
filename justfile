set positional-arguments

# List available recipes
default:
    @just --list

# Build the Docker image
build-image:
    docker compose build

# Install dependencies from yarn.lock
install: build-image
    docker compose run --rm --no-deps app yarn install

# Start the dev server on http://localhost:3000
start: install
    docker compose up app

# Stop and remove containers
down:
    docker compose down

# Create a production build in ./build
build: install
    docker compose run --rm --no-deps app yarn build

# Run the tests once
test: install
    docker compose run --rm --no-deps -e CI=true app yarn test

# Run an arbitrary yarn command, e.g. `just yarn add lodash`
yarn *args: build-image
    docker compose run --rm --no-deps app yarn "$@"

# Open a shell in the container
shell: build-image
    docker compose run --rm --no-deps app bash

# Remove containers and the node_modules volume
clean:
    docker compose down -v
