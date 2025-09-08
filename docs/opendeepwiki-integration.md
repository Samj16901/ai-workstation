# OpenDeepWiki Integration Guide

This guide shows how to integrate OpenDeepWiki, an AI-driven code knowledge base, with your AI Workstation.

## What is OpenDeepWiki?

OpenDeepWiki is an open-source project that transforms code repositories into searchable knowledge bases using AI. It provides:

- **Repository Analysis**: Automatic code structure analysis
- **Documentation Generation**: AI-generated README and documentation
- **Code Understanding**: Natural language queries about your codebase
- **Knowledge Graphs**: Visual representation of code relationships
- **MCP Support**: Model Context Protocol for AI integration

## Quick Start

### 1. Deploy OpenDeepWiki

```bash
# Start OpenDeepWiki alongside your existing stack
docker compose -f opendeepwiki-compose.yml up -d
```

### 2. Access the Interface

- **Web Interface**: http://localhost:8090
- **From Mobile**: http://YOUR_IP:8090 (via navigation hub)

### 3. Configure AI Integration

OpenDeepWiki is pre-configured to use your existing Ollama instance:

```yaml
environment:
  - CHAT_MODEL=llama3.2:3b
  - CHAT_ENDPOINT=http://ollama:11434/v1
  - CHAT_API_KEY=ollama
```

## Features & Integration

### Repository Analysis

1. **Add Repository**: Upload ZIP files or connect to Git repositories
2. **AI Processing**: Automatic code analysis and documentation generation
3. **Search & Query**: Natural language questions about your code

### Integration with Existing Services

#### RAG Pipeline Integration
- **Vector Storage**: Connects to your Qdrant instance
- **Document Processing**: Works with Docling for advanced parsing
- **Knowledge Sharing**: Integrates with Open WebUI for unified chat

#### Workflow Automation
- **n8n Integration**: Automate repository analysis workflows
- **Webhook Support**: Trigger analysis on code changes
- **API Access**: RESTful API for custom integrations

### MCP (Model Context Protocol) Support

OpenDeepWiki can serve as an MCP server for other AI tools:

```json
{
  "mcpServers": {
    "OpenDeepWiki": {
      "url": "http://localhost:8090/sse?owner=YOUR_ORG&name=YOUR_REPO"
    }
  }
}
```

## Use Cases

### Code Documentation
- Generate comprehensive README files
- Create API documentation
- Explain complex code structures

### Knowledge Management
- Team onboarding with searchable codebase
- Legacy code understanding
- Architecture documentation

### AI-Assisted Development
- Code review insights
- Refactoring suggestions
- Dependency analysis

## Configuration Options

### Environment Variables

```yaml
# Core Configuration
KOALAWIKI_REPOSITORIES=/repositories
TASK_MAX_SIZE_PER_USER=5

# AI Models
CHAT_MODEL=llama3.2:3b
ANALYSIS_MODEL=llama3.2:3b

# Database
ConnectionStrings__DefaultConnection=Data Source=/app/data/wiki.db

# Integration URLs
RAG_INTEGRATION_URL=http://open-webui:8080
VECTOR_DB_URL=http://qdrant:6333
```

### Volume Mounts

```yaml
volumes:
  - ./opendeepwiki-data:/app/data          # Database and config
  - ./repositories:/repositories           # Repository storage
  - ./models:/app/models                   # Model cache
```

## Workflow Examples

### 1. Analyze Your AI Workstation

```bash
# Upload your AI Workstation repository
curl -X POST http://localhost:8090/api/repositories \
  -F "file=@your-repo.zip" \
  -F "name=ai-workstation"
```

### 2. Query Your Code

```bash
# Ask questions about your codebase
curl -X POST http://localhost:8090/api/chat \
  -H "Content-Type: application/json" \
  -d '{"message": "How does the Docker Swarm configuration work?"}'
```

### 3. Generate Documentation

```bash
# Trigger documentation generation
curl -X POST http://localhost:8090/api/repositories/ai-workstation/generate-docs
```

## Troubleshooting

### Common Issues

1. **Service Not Starting**
   ```bash
   docker compose -f opendeepwiki-compose.yml logs
   ```

2. **AI Model Connection**
   - Verify Ollama is running: `docker service ls | grep ollama`
   - Check network connectivity: `docker network ls`

3. **Repository Upload Fails**
   - Check file size limits
   - Verify volume permissions
   - Monitor disk space

### Performance Optimization

- **Resource Allocation**: Adjust memory limits based on repository size
- **Model Selection**: Use smaller models for faster processing
- **Batch Processing**: Configure parallel task limits

## Advanced Configuration

### Custom Models

```yaml
environment:
  - CHAT_MODEL=your-custom-model
  - CHAT_ENDPOINT=http://your-endpoint/v1
  - CHAT_API_KEY=your-api-key
```

### Database Options

#### PostgreSQL
```yaml
environment:
  - ConnectionStrings__DefaultConnection=Host=postgres;Database=opendeepwiki;Username=user;Password=pass
```

#### MySQL
```yaml
environment:
  - ConnectionStrings__DefaultConnection=Server=mysql;Database=opendeepwiki;Uid=user;Pwd=pass;
```

## Integration with Navigation Hub

OpenDeepWiki is automatically included in your mobile navigation interface:

- **Visual Status**: Real-time health indicators
- **Quick Access**: Direct links from navigation hub
- **Mobile Optimized**: Responsive interface for mobile devices

Access via the "🧠 Knowledge Services" quick action button!

## Next Steps

1. **Upload Your First Repository**: Start with your AI Workstation codebase
2. **Explore Features**: Try natural language queries about your code
3. **Configure Workflows**: Set up automated analysis with n8n
4. **Customize Models**: Experiment with different AI models for analysis

OpenDeepWiki enhances your AI Workstation with powerful code intelligence capabilities, making your entire codebase searchable and understandable through natural language!
