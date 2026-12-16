# Contributing to AI Workstation

We welcome contributions to the AI Workstation project! This guide will help you get started.

## Development Setup

1. **Fork the repository**
2. **Clone your fork**:
   ```bash
   git clone https://github.com/yourusername/ai-workstation.git
   cd ai-workstation
   ```
3. **Set up development environment**:
   ```bash
   ./setup.sh  # or setup.ps1 on Windows
   ```

## Project Structure

```
ai-workstation/
├── stack-complete-with-opendeepwiki.yml  # Swarm stack, including Homepage
├── comfy-compose.yml          # ComfyUI GPU service
├── traefik-dynamic.yml        # File-provider Traefik routes (ComfyUI)
├── homepage/                  # Homepage dashboard config (port 8095)
├── legacy/navigation.html     # Retired static navigation page (not served)
├── setup.sh / setup.ps1       # Deployment scripts
├── docs/                      # Documentation
├── .github/                   # GitHub workflows and templates
└── README.md                  # Main documentation
```

## Making Changes

### Code Style
- Use clear, descriptive variable names
- Comment complex Docker configurations
- Follow Docker Compose best practices
- Maintain mobile-responsive design principles

### Testing Changes
1. **Test locally**: Ensure changes work in your environment
2. **Test Homepage**: Open port 8095 and confirm new links render
3. **Test different hardware**: Consider various GPU configurations
4. **Document changes**: Update relevant documentation

### Commit Guidelines
- Use clear, descriptive commit messages
- Reference issues when applicable
- Keep commits focused and atomic

Example commit message:
```
feat(homepage): Add a service to the dashboard

- Implement real-time health checking
- Add visual status indicators to service cards
- Update mobile interface with status feedback

Fixes #123
```

## Types of Contributions

### Bug Reports
When reporting bugs, include:
- Operating system and version
- Docker version
- Hardware specifications (especially GPU)
- Steps to reproduce
- Expected vs actual behavior
- Relevant logs

### Feature Requests
For new features, provide:
- Clear description of the feature
- Use case and benefits
- Proposed implementation approach
- Any relevant examples or references

### Documentation
Help improve documentation by:
- Fixing typos and grammar
- Adding missing information
- Improving clarity and organization
- Adding examples and tutorials

### Code Contributions
Areas where contributions are welcomed:
- New service integrations
- Mobile interface improvements
- Performance optimizations
- Security enhancements
- Cross-platform compatibility

## Development Guidelines

### Docker Services
- Use official images when possible
- Include health checks
- Proper resource limits
- Clear environment variable documentation

### Homepage
- Keep service edits in `homepage/services.yaml`
- Preserve the dark slate theme (`theme: dark`, `color: slate`)
- Do not commit secrets or mount the Docker socket into Homepage
- Confirm port 8095 still reaches the dashboard

### Documentation
- Keep README.md current
- Update deployment guides
- Include troubleshooting information
- Provide clear examples

## Submitting Changes

1. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes**
3. **Test thoroughly**
4. **Commit with clear messages**
5. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request**

### Pull Request Guidelines
- Provide clear description of changes
- Reference related issues
- Include testing information
- Update documentation if needed
- Ensure all checks pass

## Code Review Process

1. **Automated checks**: GitHub Actions will run tests
2. **Community review**: Other contributors may provide feedback
3. **Maintainer review**: Core maintainers will review changes
4. **Merge**: Approved changes will be merged

## Getting Help

- **GitHub Issues**: For bugs and feature requests
- **Discussions**: For questions and general discussion
- **Discord**: Real-time community chat (if available)

## Recognition

Contributors will be recognized in:
- README.md contributors section
- Release notes for significant contributions
- GitHub contributor graphs

Thank you for contributing to the AI Workstation project!
