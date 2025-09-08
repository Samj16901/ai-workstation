# AI Workstation - Hybrid Docker Architecture

A comprehensive AI development environment combining Docker Swarm and GPU-accelerated services with mobile-responsive navigation.

## 🚀 Quick Start

```bash
# Clone the repository
git clone https://github.com/yourusername/ai-workstation.git
cd ai-workstation

# Initialize Docker Swarm (if not already done)
docker swarm init

# Deploy the stack
docker stack deploy -c stack-dev-alongside.yml stack-dev

# Start ComfyUI (GPU service)
docker compose -f comfy-compose.yml up -d

# Access the navigation page
open http://localhost:8095
```

## 📱 Mobile Access

Access all services from your mobile device using your local IP:
- **Navigation Hub**: `http://YOUR_LOCAL_IP:8095`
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
| Navigation | 8095 | Mobile hub | Swarm |
| Traefik | 8091 | Proxy dashboard | Swarm |

## 🔧 Configuration

### Environment Variables

The stack uses comprehensive environment variable configuration:

- **RAG Configuration**: Embedding models, chunk sizes, retrieval settings
- **Vector Database**: Qdrant integration with multitenancy
- **Model Management**: Ollama with automatic model downloads
- **Mobile Optimization**: Responsive navigation interface

### Key Features

- ✅ **RAG Pipeline**: Complete document upload and retrieval system
- ✅ **Vector Embeddings**: mxbai-embed-large for superior performance
- ✅ **GPU Acceleration**: ComfyUI with RTX 4080 support
- ✅ **Mobile Interface**: iPhone-optimized navigation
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
   docker stack deploy -c stack-dev-alongside.yml stack-dev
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

### Mobile Dashboard
The navigation interface at port 8095 provides:
- Service status indicators
- Quick access to all components
- Mobile-optimized touch interface
- Automatic IP address detection

## 🛠️ Development

### Adding New Services

1. Add service definition to `stack-dev-alongside.yml`
2. Configure Traefik entrypoint and routing
3. Update navigation.html with new service card
4. Test mobile responsiveness

### GPU Service Integration

GPU services use separate Docker Compose:
1. Add service to `comfy-compose.yml`
2. Configure in `traefik-dynamic.yml`
3. Ensure network connectivity

## 📱 Mobile Optimization

### Features
- **Responsive Design**: Optimized for iPhone and Android
- **Service Status**: Real-time health checking
- **Quick Actions**: Batch operations and shortcuts
- **Touch Interface**: Large touch targets and smooth animations

### Access Methods
- Bookmark `http://YOUR_IP:8095` on mobile
- Use "Add to Home Screen" for app-like experience
- All service links automatically adapt to network IP

## 🔐 Security Considerations

- Services run on private overlay network
- No external authentication required (local development)
- Container isolation and resource limits
- Regular security updates recommended

## 📚 Documentation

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
