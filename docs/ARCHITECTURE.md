# ARCHITECTURE.md
ORION Platform – Architektur- und Infrastrukturübersicht

## 1. Überblick
Die ORION-Plattform stellt eine sichere, containerisierte und reproduzierbare Entwicklungsumgebung bereit. Die Architektur basiert vollständig auf Docker, Coder, PostgreSQL und einem Reverse Proxy mit TLS-Termination. Sie ist so konzipiert, dass sie später ohne strukturelle Anpassungen in Kubernetes portiert werden kann.

## 2. Komponentenübersicht
### 2.1 Reverse Proxy (Ingress Layer)
- TLS-Terminierung
- Weiterleitung zu Coder
- Schutz vor direkten Backend-Zugriffen

### 2.2 Coder (Application Layer)
- Web UI und API
- Workspace Lifecycle Management
- Devcontainer / VS Code Server / JetBrains
- Authentifizierung und Policies

### 2.3 PostgreSQL (Data Layer)
- Speichert Coder-Metadaten
- Dedizierter Docker-Container
- Interne Netzwerk-Isolation

## 3. Netzwerkarchitektur
```
Browser -> Reverse Proxy -> Coder -> PostgreSQL
```

## 4. Zertifikatsmanagement
- Domain-Zertifikat für coder.<domain>
- CA-Bundle im Container aktualisiert
- TLS enforced

## 5. Workspace-Architektur
- VS Code Server / JetBrains Rider
- .NET SDK, PowerShell 7, Git
- Devcontainer Bootstrap

## 6. Backup & Recovery
- PostgreSQL Dumps
- Restore-Fähigkeit validiert

## 7. Skalierbarkeit & Kubernetes
- IST: Docker Single Node
- SOLL: Kubernetes mit Traefik/Nginx, PVCs, StatefulSets

## 8. Sicherheitsarchitektur
- CIS Hardening
- Firewall-Minimalprinzip
- Secrets Management über Ansible Vault

## 9. Diagramme (Mermaid)
High-Level Diagram:
```mermaid
flowchart TD
A[Browser Client] -->|HTTPS 443| B(Reverse Proxy)
B --> C(Coder Server)
C -->|Docker API| D(Docker Engine)
C -->|DB Connection| E[(PostgreSQL)]
```