# Deployment Guide

This guide covers deploying the AI Workstation in different environments.

## Quick Deployment

### Windows (PowerShell)
```powershell
./setup.ps1
```

### Linux/macOS (Bash)
```bash
chmod +x setup.sh
./setup.sh
```

## Manual Deployment

### 1. Initialize Docker Swarm
```bash
docker swarm init
```

### 2. Create Data Directories
```bash
mkdir -p stack-data/{openwebui,qdrant,portainer,n8n,docling}
mkdir -p comfyui-data/{models,output,input,user,custom_nodes}
mkdir -p models
```

### 3. Deploy Services
```bash
# Deploy main stack
docker stack deploy -c stack-dev-alongside.yml stack-dev

# Start GPU services
docker compose -f comfy-compose.yml up -d
```

## Verification

### Check Service Status
```bash
# Swarm services
docker service ls

# ComfyUI status
docker compose -f comfy-compose.yml ps
```

### Service Health
- **Navigation Hub**: http://localhost:8095
- **Open WebUI**: http://localhost:8081
- **Traefik Dashboard**: http://localhost:8091

## Configuration

### Environment Variables

Key configuration options in `stack-dev-alongside.yml`:

```yaml
# RAG Configuration
- RAG_EMBEDDING_MODEL=mxbai-embed-large:latest
- CHUNK_SIZE=1000
- RAG_TOP_K=5

# Vector Database
- VECTOR_DB=qdrant
- QDRANT_URI=http://qdrant:6333

# Model Management
- DEFAULT_MODELS=llama3.2:3b,lfm2:latest
```

### Ports

| External Port | Internal Port | Service |
|---------------|---------------|---------|
| 8081 | 8000 | Open WebUI |
| 8082 | 8001 | Dozzle |
| 8083 | 8002 | Portainer |
| 8084 | 8003 | Qdrant |
| 8085 | 8004 | ComfyUI |
| 8086 | 8005 | n8n |
| 8087 | 8006 | Docling |
| 8095 | 8007 | Navigation |
| 8091 | 8080 | Traefik |

## Production Considerations

### Security
- Enable authentication for public access
- Use HTTPS with SSL certificates
- Configure firewall rules
- Regular security updates

### Performance
- Monitor resource usage with Portainer/Dozzle
- Scale services based on demand
- Optimize GPU memory allocation
- Regular cleanup of old containers/images

### Backup
```bash
# Backup data volumes
docker run --rm -v stack-data:/data -v $(pwd):/backup alpine tar czf /backup/stack-backup.tar.gz -C /data .

# Backup models
tar czf models-backup.tar.gz models/
```

### Monitoring
- Use Dozzle for real-time logs
- Portainer for container management
- Traefik dashboard for routing status
- Custom health checks via navigation page

## Troubleshooting

### Common Issues

1. **Port Conflicts**
   - Check existing port usage: `netstat -tlnp | grep 808`
   - Modify port mappings in stack file

2. **GPU Not Available**
   - Verify NVIDIA Docker: `docker run --rm --gpus all nvidia/cuda:11.0-base nvidia-smi`
   - Check GPU driver compatibility

3. **Services Not Starting**
   - Check logs: `docker service logs stack-dev_SERVICE_NAME`
   - Verify resource requirements
   - Check network connectivity

4. **Mobile Access Issues**
   - Verify firewall settings
   - Check network connectivity
   - Use correct IP address

### Log Collection
```bash
# Collect all service logs
mkdir -p logs
for service in $(docker service ls --format "{{.Name}}"); do
    docker service logs $service > logs/${service}.log 2>&1
done
```
