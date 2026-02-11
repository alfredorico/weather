# weatherapp

A simple weather lookup app built with Rails 7. Enter geographic coordinates (latitude and longitude) and get real-time weather data — including city name, temperature, and current conditions — powered by the [OpenWeather API](https://openweathermap.org/api).

A dockerized full-stack Rails web application with Hotwire.

## Tech Stack

- **Backend**: Ruby 3.4, Rails 7 (full-stack with Hotwire)

- **Database**: PostgreSQL 15
- **Containerization**: Docker & Docker Compose

## Getting Started

### Prerequisites

- Docker
- Docker Compose

### Initial Setup

1. **Run setup**:

   ```bash
   make setup
   ```

2. **Start the application**:

   ```bash
   make up
   ```

### Available Commands

| Command | Description |
|---------|-------------|
| `make up` | Start all services |
| `make down` | Stop all services |
| `make restart` | Restart all services |
| `make console` | Rails console |
| `make shell` | Bash shell in container |
| `make migrate` | Run database migrations |
| `make test` | Run Rails tests |
| `make rspec` | Run RSpec tests |
| `make pg` | PostgreSQL console |
| `make rails <cmd>` | Run any Rails command |
| `make bundle <cmd>` | Run any Bundler command |

| `make assets` | Precompile assets |

### URLs

- **App**: http://localhost:3000

- **Database**: localhost:5432

## Project Structure

```
weatherapp/
├── weatherapp-app/          # Rails web application
├── docker-compose.yml   # Docker services configuration
└── makefile             # Development shortcuts
```
