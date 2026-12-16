# ADR 2026-12-16: Run GitLab outside Docker Desktop on the PowerEdge

- **Status:** Accepted direction (not yet planned or scheduled)
- **Decided by:** Sam Jensen, by voice, Dec 16, 2026 at 12:41 AM PT
- **Recorded by:** Ari, on behalf of Sam. Recorded here because the local GitLab was unreachable; copy it to an issue in the local GitLab once it is back.

## Context

- GitLab CE 19.6.4 runs as the Docker Compose service `poweredge-gitlab-gitlab-1` on Docker Desktop 4.102.0 (WSL2 backend) on the Dell PowerEdge T350 (WIN-1UUBITQJOMM, Windows Server 2022).
- The compose file is `C:\Users\Administrator\Documents\PowerEdge-GitLab-Lab\compose.yaml`. Data lives in the Docker named volumes `gitlab_config`, `gitlab_data` and `gitlab_logs`.
- On Dec 15–16, 2026 GitLab hung (8080 and tailnet 8445 timing out) and the Docker engine wedged. A Docker Desktop restart takes down **every** container (about 48, including Open WebUI, mail, GEOSINT and Home Assistant), and GitLab hung again after it came back.
- The server's base infrastructure is Windows Server: IIS proxies on 8090/8099, Tailscale Serve, scheduled tasks and SQL Server.

## Decision

- GitLab should eventually run outside Docker Desktop, managed natively on the Windows Server base, so that Docker Desktop restarts or updates no longer take source control and project management down.
- Projects stay cross-platform in design: nothing new should assume Windows-only or Docker-only hosting.

## Important constraint

GitLab (Omnibus) has no native Windows build; it requires Linux. On this server, "native" in practice means one of:

1. A **Hyper-V Linux VM** (Ubuntu LTS). This needs the Hyper-V role added. It gives the strongest isolation: its own memory and kernel, independent of Docker Desktop and WSL.
2. A **dedicated WSL2 distro** (Ubuntu with systemd). It is independent of Docker Desktop but shares the WSL VM, so `wsl --shutdown` still affects it.

Option 1 best matches the goal. Choosing between them is an open decision.

## Migration outline (when scheduled; needs Sam's approval)

1. Install Omnibus 19.6.4 CE, the same version, on the new host.
2. Move the `GITLAB_OMNIBUS_CONFIG` settings (external_url, Pages on 8092, and so on) into `/etc/gitlab/gitlab.rb`.
3. Run `gitlab-backup create` in the current container, then copy the backup, `gitlab-secrets.json` and `gitlab.rb` and restore them.
4. Re-point the IIS proxies (8090, 8099), the Pages forward (8092) and the Tailscale Serve route (8445) to the new host.
5. Keep the Docker volumes untouched until the new host is verified, as the rollback path.

## Related idea: port/architecture bot

Sam's idea: a bot that maps how IIS sites, reverse proxies, Tailscale Serve routes, Docker port forwards and load handling fit together on the Windows Server base. It would produce a living port/topology map and flag dead routes (for example, Serve 8451 pointing to the stopped IIS site on 8095). Not built yet. Like other monitors, it would be read-only until Sam approves any actions.
