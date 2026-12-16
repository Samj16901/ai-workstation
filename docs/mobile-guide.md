# Mobile Access

Homepage on port 8095 is the dashboard for phones and desktops. The theme is dark slate.

## Accessing from Mobile

1. **Find your computer's IP address**:
   - Windows: `ipconfig | findstr "IPv4"`
   - macOS/Linux: `ifconfig | grep inet`

2. **Allow that host.** Homepage checks the `Host` header. Before you open the dashboard from a phone, include the address in `HOMEPAGE_ALLOWED_HOSTS` (comma-separated, no spaces) and redeploy:

   ```bash
   export HOMEPAGE_ALLOWED_HOSTS=localhost:8095,127.0.0.1:8095,[::1]:8095,YOUR_COMPUTER_IP:8095
   docker stack deploy -c stack-complete-with-opendeepwiki.yml stack-dev
   ```

   On a trusted network you can set `HOMEPAGE_ALLOWED_HOSTS=*` instead.

3. **On your mobile device**, navigate to:

   ```
   http://YOUR_COMPUTER_IP:8095
   ```

4. **Bookmark the page** or use "Add to Home Screen".

## Service links

Cards use the same names and descriptions as the old navigation page. The hrefs are `http://localhost:<port>`, which open on the workstation itself. From a phone, browse to `http://YOUR_IP:<port>` directly, or edit `homepage/services.yaml` and replace `localhost` with your LAN IP.

| Service | Group | Mobile URL Pattern | Purpose |
|---------|-------|-------------------|---------|
| Open WebUI | Primary | `http://YOUR_IP:8081` | Chat with AI models |
| Qdrant | Primary | `http://YOUR_IP:8084` | Vector database |
| Docling | Primary | `http://YOUR_IP:8087` | Document processing |
| OpenDeepWiki | Knowledge | `http://YOUR_IP:8090` | Code knowledge base |
| ComfyUI | GPU | `http://YOUR_IP:8085` | Generate images |
| n8n | Utility | `http://YOUR_IP:8086` | Workflow automation |
| Portainer | Utility | `http://YOUR_IP:8083` | Container management |
| Dozzle | Utility | `http://YOUR_IP:8082` | Container logs |
| Traefik Dashboard | Utility | `http://YOUR_IP:8091` | Proxy routes |

## Troubleshooting

### Host validation failed
- The address in the browser bar, including `:8095`, must be in `HOMEPAGE_ALLOWED_HOSTS`
- Redeploy the stack after changing the variable
- Homepage logs print the rejected host when `LOG_TARGETS=stdout`

### Cannot Connect
- Verify both devices are on the same network
- Check firewall settings
- Ensure Docker services are running

### Service Unavailable
- Individual services may still be starting
- Check container logs with Dozzle (port 8082)
- Restart services through Portainer (port 8083)
