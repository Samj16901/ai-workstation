# Mobile Navigation Guide

The AI Workstation includes a responsive mobile navigation interface designed for iPhone and Android devices.

## Accessing from Mobile

1. **Find your computer's IP address**:
   - Windows: `ipconfig | findstr "IPv4"`
   - macOS/Linux: `ifconfig | grep inet`

2. **On your mobile device**, navigate to:
   ```
   http://YOUR_COMPUTER_IP:8095
   ```

3. **Bookmark the page** for quick access

## Features

### Service Cards
- **Visual indicators**: Each service shows online/offline status
- **Touch-optimized**: Large touch targets for mobile interaction
- **Service information**: Description and port numbers for each service

### Quick Actions
- **Check All Services**: Test connectivity to all running services
- **Copy Base IP**: Copy your computer's IP address for sharing
- **Open All Services**: Launch primary services in new tabs

### Responsive Design
- **Mobile-first**: Optimized for small screens
- **Dark theme**: Easy on the eyes in low light
- **Smooth animations**: Modern interface with touch feedback

## Service Access

From the navigation hub, you can access:

| Service | Mobile URL Pattern | Purpose |
|---------|-------------------|---------|
| Open WebUI | `http://YOUR_IP:8081` | Chat with AI models |
| ComfyUI | `http://YOUR_IP:8085` | Generate images |
| Qdrant | `http://YOUR_IP:8084` | Vector database |
| n8n | `http://YOUR_IP:8086` | Workflow automation |

## Tips for Mobile Use

1. **Add to Home Screen**: Most mobile browsers allow you to add the navigation page to your home screen for app-like access

2. **Network Requirements**: Ensure your mobile device is on the same WiFi network as your computer

3. **Service Status**: The navigation page automatically checks service health and displays status indicators

4. **Portrait Mode**: The interface is optimized for portrait orientation but works in landscape too

## Troubleshooting

### Cannot Connect
- Verify both devices are on the same network
- Check Windows Firewall settings
- Ensure Docker services are running

### Slow Loading
- Check your WiFi signal strength
- Some services may take time to start up
- Use the "Check All Services" feature to verify status

### Service Unavailable
- Individual services may be starting up
- Check container logs using Dozzle (port 8082)
- Restart services if needed through Portainer (port 8083)
