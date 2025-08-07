# n8n Docker Compose Setup

This Docker Compose configuration sets up a complete n8n workflow automation environment with PostgreSQL, Redis, and Qdrant vector database.

## Services Included

- **n8n**: Workflow automation platform (Port: 5678)
- **PostgreSQL**: Primary database for n8n data (Port: 5432)
- **Redis**: Cache and queue management (Port: 6379)
- **Qdrant**: Vector database for AI/ML workflows (Ports: 6333, 6334)

## Data Persistence

All service data is mapped to local directories under `./data/`:

```
data/
├── n8n/        # n8n workflows, credentials, and settings
├── postgres/   # PostgreSQL database files
├── redis/      # Redis persistence files
└── qdrant/     # Qdrant vector database storage
```

## Quick Start

1. **Copy and customize environment variables:**
   ```bash
   cp .env.example .env
   # Edit .env file and change the encryption key and passwords
   ```

2. **Start all services:**
   ```bash
   docker-compose up -d
   ```

3. **Access n8n:**
   Open http://localhost:5678 in your browser

4. **Check service status:**
   ```bash
   docker-compose ps
   ```

5. **View logs:**
   ```bash
   # All services
   docker-compose logs -f
   
   # Specific service
   docker-compose logs -f n8n
   ```

## Service URLs

- **n8n Web Interface**: http://localhost:5678
- **PostgreSQL**: localhost:5432
- **Redis**: localhost:6379
- **Qdrant Web UI**: http://localhost:6333/dashboard
- **Qdrant API**: http://localhost:6333

## Important Security Notes

1. **Change default passwords** in the `.env` file before running in production
2. **Generate a secure encryption key** for n8n (32+ characters recommended)
3. **Configure firewall rules** if exposing services externally
4. **Use SSL/TLS** in production environments

## Useful Commands

```bash
# Start services
docker-compose up -d

# Stop services
docker-compose down

# Stop and remove volumes (WARNING: This will delete all data)
docker-compose down -v

# Update to latest images
docker-compose pull
docker-compose up -d

# Backup data
tar -czf n8n-backup-$(date +%Y%m%d).tar.gz data/

# Restore from backup (stop services first)
docker-compose down
tar -xzf n8n-backup-YYYYMMDD.tar.gz
docker-compose up -d
```

## Connecting to Qdrant from n8n

To use Qdrant in your n8n workflows:

- **Host**: `qdrant` (internal Docker network)
- **Port**: `6333`
- **API Endpoint**: `http://qdrant:6333`

## Troubleshooting

1. **Permission issues with data directories:**
   ```bash
   sudo chown -R $(id -u):$(id -g) data/
   ```

2. **Services not starting:**
   ```bash
   docker-compose logs [service-name]
   ```

3. **Reset all data (WARNING: Destructive):**
   ```bash
   docker-compose down
   rm -rf data/
   docker-compose up -d
   ```

## Environment Variables

Key environment variables you should customize:

- `N8N_ENCRYPTION_KEY`: Encryption key for sensitive data
- `POSTGRES_PASSWORD`: PostgreSQL password
- `REDIS_PASSWORD`: Redis password
- `GENERIC_TIMEZONE`: Your timezone (e.g., "America/New_York")

## Database Access

To connect to PostgreSQL directly:
```bash
docker-compose exec postgres psql -U n8n -d n8n
```

To connect to Redis:
```bash
docker-compose exec redis redis-cli -a redis_password
```
