# AI Workstation Setup Script

# Check if Docker Swarm is initialized
if (-not (docker info 2>`$null | Select-String "Swarm: active")) {
    Write-Host "Initializing Docker Swarm..." -ForegroundColor Yellow
    docker swarm init
}

# Create required directories
Write-Host "Creating data directories..." -ForegroundColor Green
$directories = @(
    "stack-data/openwebui",
    "stack-data/qdrant", 
    "stack-data/portainer",
    "stack-data/n8n",
    "stack-data/docling",
    "comfyui-data/models",
    "comfyui-data/output",
    "comfyui-data/input",
    "comfyui-data/user",
    "comfyui-data/custom_nodes",
    "models"
)

foreach ($dir in $directories) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        Write-Host "Created: $dir" -ForegroundColor Cyan
    }
}

# Deploy the main stack
Write-Host "Deploying Docker Swarm stack..." -ForegroundColor Green
docker stack deploy -c stack-complete-with-opendeepwiki.yml stack-dev

# Wait for services to start
Write-Host "Waiting for services to initialize..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Start ComfyUI (GPU service)
Write-Host "Starting ComfyUI GPU service..." -ForegroundColor Green
docker compose -f comfy-compose.yml up -d

# Start OpenDeepWiki (Code Knowledge Base)
Write-Host "Starting OpenDeepWiki..." -ForegroundColor Green
docker compose -f opendeepwiki-compose.yml up -d

# Display service status
Write-Host "`nService Status:" -ForegroundColor Green
docker service ls
docker compose -f comfy-compose.yml ps
docker compose -f opendeepwiki-compose.yml ps

Write-Host "`nSetup Complete! 🚀" -ForegroundColor Green
Write-Host "Homepage: http://localhost:8095" -ForegroundColor Cyan
Write-Host "Open WebUI: http://localhost:8081" -ForegroundColor Cyan
Write-Host "ComfyUI: http://localhost:8085" -ForegroundColor Cyan
Write-Host "OpenDeepWiki: http://localhost:8090" -ForegroundColor Cyan
