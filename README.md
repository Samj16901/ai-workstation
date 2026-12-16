# AI Workstation - Hybrid Docker Architecture

A comprehensive AI development environment combining Docker Swarm and GPU-accelerated services with a [Homepage](https://gethomepage.dev/) dashboard.

## 🚀 Quick Start

```bash
# Clone the repository
git clone https://github.com/yourusername/ai-workstation.git
cd ai-workstation

# Initialize Docker Swarm (if not already done)
docker swarm init

# Deploy the stack
docker stack deploy -c stack-complete-with-opendeepwiki.yml stack-dev

# Start ComfyUI (GPU service)
docker compose -f comfy-compose.yml up -d

# Open the Homepage dashboard
open http://localhost:8095
```

## 📱 Mobile Access

Access all services from your mobile device using your local IP:
- **Homepage**: `http://YOUR_LOCAL_IP:8095`
- **Open WebUI**: `http://YOUR_LOCAL_IP:8081`
- **ComfyUI**: `http://YOUR_LOCAL_IP:8085`

## 🏗️ Architecture

### Hybrid Design
- **Docker Swarm**: CPU-based services (Open WebUI, Ollama, Qdrant, etc.)
- **Docker Compose**: GPU services (ComfyUI with CUDA acceleration)
- **Traefik**: Unified reverse proxy for both architectures

### Service Portfolio

| Service | Port | Purpose | Type |
|---------|------|---------|------|
| Open WebUI | 8081 | Chat interface with RAG | Swarm |
| Dozzle | 8082 | Container logs viewer | Swarm |
| Portainer | 8083 | Docker management | Swarm |
| Qdrant | 8084 | Vector database | Swarm |
| ComfyUI | 8085 | Image generation | Compose |
| n8n | 8086 | Workflow automation | Swarm |
| Docling | 8087 | Document processing | Swarm |
| OpenDeepWiki | 8090 | Code knowledge base | Compose |
| Homepage | 8095 | Service dashboard | Swarm |
| Traefik | 8091 | Proxy dashboard | Swarm |

## 🔧 Configuration

### Environment Variables

The stack uses comprehensive environment variable configuration:

- **RAG Configuration**: Embedding models, chunk sizes, retrieval settings
- **Vector Database**: Qdrant integration with multitenancy
- **Model Management**: Ollama with automatic model downloads
- **Homepage**: Dark slate dashboard (`homepage/*.yaml`)

### Key Features

- ✅ **RAG Pipeline**: Complete document upload and retrieval system
- ✅ **Vector Embeddings**: mxbai-embed-large for superior performance
- ✅ **GPU Acceleration**: ComfyUI with RTX 4080 support
- ✅ **Homepage Dashboard**: Dark slate links for every service
- ✅ **Workflow Automation**: n8n with pre-configured integrations
- ✅ **Container Management**: Portainer and Dozzle monitoring
- ✅ **Document Processing**: Docling for advanced PDF extraction

## 📦 Installation

### Prerequisites

- Docker 20.10+ with Swarm mode
- Docker Compose v2
- NVIDIA Docker runtime (for GPU services)
- 16GB+ RAM recommended
- NVIDIA GPU (RTX 4080 or equivalent)

### Step-by-Step Setup

1. **Initialize Docker Swarm**
   ```bash
   docker swarm init
   ```

2. **Create required directories**
   ```bash
   mkdir -p stack-data/{openwebui,qdrant,portainer,n8n,docling}
   mkdir -p models
   ```

3. **Deploy main stack**
   ```bash
   docker stack deploy -c stack-complete-with-opendeepwiki.yml stack-dev
   ```

4. **Start GPU services**
   ```bash
   docker compose -f comfy-compose.yml up -d
   ```

5. **Verify deployment**
   ```bash
   docker service ls
   docker compose ps
   ```

## 🔍 Monitoring & Management

### Service Health
- **Portainer**: Docker container management at port 8083
- **Dozzle**: Real-time logs at port 8082
- **Traefik Dashboard**: Routing status at port 8091

### Homepage
The dashboard at port 8095 is [Homepage](https://gethomepage.dev/) `v2.10.0` (the same app as the Kube stack). It replaces the static navigation page. Configuration is in `homepage/`:

- `services.yaml` — every previous service link, in Primary, Knowledge, GPU, and Utility groups
- `settings.yaml` — title, dark slate theme, layout
- `bookmarks.yaml` — documentation links
- `widgets.yaml` — web search
- `docker.yaml` and `kubernetes.yaml` — both disabled (no Docker socket; this stack is not Kubernetes)

`http://localhost:8095` stays the bookmark. A phone bookmark to a LAN IP needs that `IP:8095` added to `HOMEPAGE_ALLOWED_HOSTS`, or `*` on a trusted network. See [docs/deployment.md](docs/deployment.md).

## 🛠️ Development

### Adding New Services

1. Add service definition to `stack-complete-with-opendeepwiki.yml`
2. Configure Traefik entrypoint and routing
3. Add the service to `homepage/services.yaml` (and `settings.yaml` layout if it needs a new group)
4. Redeploy the stack so Homepage reloads the config mount

### GPU Service Integration

GPU services use separate Docker Compose:
1. Add service to `comfy-compose.yml`
2. Configure in `traefik-dynamic.yml`
3. Ensure network connectivity

## 📱 Mobile Access

Homepage is responsive. Bookmark `http://YOUR_IP:8095` and, if you want, use "Add to Home Screen".

Service links in `homepage/services.yaml` are `http://localhost:<port>`. On a phone, either open each service as `http://YOUR_IP:<port>` or replace `localhost` in that file with your LAN IP. Also add `YOUR_IP:8095` to `HOMEPAGE_ALLOWED_HOSTS` before the phone can load the dashboard. Details are in [docs/mobile-guide.md](docs/mobile-guide.md).

## 🔐 Security Considerations

- Services run on private overlay network
- No external authentication required (local development)
- Container isolation and resource limits
- Regular security updates recommended

## 📚 Documentation

- [Homepage](https://gethomepage.dev/)
- [Docker Swarm Documentation](https://docs.docker.com/engine/swarm/)
- [Traefik Configuration](https://doc.traefik.io/traefik/)
- [Open WebUI Setup](https://docs.openwebui.com/)
- [ComfyUI Documentation](https://github.com/comfyanonymous/ComfyUI)

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Test with your hardware configuration
4. Submit pull request with detailed description

## 📄 License

MIT License - see LICENSE file for details

## 🆘 Troubleshooting

### Common Issues

**Port Conflicts**
```bash
# Check port usage
netstat -tlnp | grep 808
```

**Service Not Starting**
```bash
# Check service logs
docker service logs stack-dev_SERVICE_NAME
```

**GPU Not Accessible**
```bash
# Verify NVIDIA runtime
docker run --rm --gpus all nvidia/cuda:11.0-base nvidia-smi
```

### Support

- Open an issue for bugs or feature requests
- Check existing issues for solutions
- Provide system information and logs

---

**Built with ❤️ for AI developers**
