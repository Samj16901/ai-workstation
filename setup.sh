#!/bin/bash

# AI Workstation Setup Script for Linux/macOS

set -e

echo "🚀 AI Workstation Setup"
echo "======================"

# Check if Docker Swarm is initialized
if ! docker info 2>/dev/null | grep -q "Swarm: active"; then
    echo "📦 Initializing Docker Swarm..."
    docker swarm init
fi

# Create required directories
echo "📁 Creating data directories..."
directories=(
    "stack-data/openwebui"
    "stack-data/qdrant" 
    "stack-data/portainer"
    "stack-data/n8n"
    "stack-data/docling"
    "comfyui-data/models"
    "comfyui-data/output"
    "comfyui-data/input"
    "comfyui-data/user"
    "comfyui-data/custom_nodes"
    "models"
)

for dir in "${directories[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
        echo "✅ Created: $dir"
    fi
done

# Deploy the main stack
echo "🐳 Deploying Docker Swarm stack..."
docker stack deploy -c stack-complete-with-opendeepwiki.yml stack-dev

# Wait for services to start
echo "⏳ Waiting for services to initialize..."
sleep 30

# Start ComfyUI (GPU service)
echo "🎨 Starting ComfyUI GPU service..."
docker compose -f comfy-compose.yml up -d

# Start OpenDeepWiki (Code Knowledge Base)
echo "📚 Starting OpenDeepWiki..."
docker compose -f opendeepwiki-compose.yml up -d

# Display service status
echo ""
echo "📊 Service Status:"
docker service ls
docker compose -f comfy-compose.yml ps
docker compose -f opendeepwiki-compose.yml ps

echo ""
echo "🎉 Setup Complete!"
echo "🏠 Homepage: http://localhost:8095"
echo "💬 Open WebUI: http://localhost:8081"
echo "🎨 ComfyUI: http://localhost:8085"
echo "📚 OpenDeepWiki: http://localhost:8090"
