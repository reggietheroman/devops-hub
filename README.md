# devops-hub

Self-hosted DevOps utility stack for managing credentials, environment files, documentation, and infrastructure tooling.

## Overview

This repository defines a local infrastructure stack designed to:
-	Manage credentials securely
-	Store and version encrypted .env files
-	Maintain internal documentation
-	Provide private DNS and routing for services

All services are self-hosted and intended for personal use and client DevOps workflows.

## Stack

### Core Services

-	Vaultwarden — password manager
-	Gitea — private Git server for .env files and projects
-	Wiki.js — internal knowledge base
-	PostgreSQL — database for Wiki.js
-	Adminer — database UI

### Network Layer

-	Pi-hole — DNS server for private domains (*.home.arpa)
-	Caddy (coming next) — reverse proxy for routing services

## Architecture

```
devops-hub
├── docker-compose.yml
├── .env
└── data/
```

## Data Storage

All persistent data is stored under:
```
${DATA_ROOT}
```

Example:
```
/home/user/.infra-data/
```

## Configuration

Create a .env file in the root directory: (also see env.example file)

```
# --- DATA ROOT ---
DATA_ROOT=~/.infra-data

# --- VAULTWARDEN ---
VAULTWARDEN_PORT=8080

# --- GITEA ---
GITEA_HTTP_PORT=3000
GITEA_SSH_PORT=2222

# --- WIKIJS ---
WIKIJS_PORT=3001

# --- POSTGRES CONFIG ---
POSTGRES_PORT=5432
POSTGRES_HOST=postgres # This is the Docker service name, Works because everything is in the same compose network
POSTGRES_USER=wikijs
POSTGRES_PASSWORD=wikijs
POSTGRES_DB=wikijs

# --- ADMINER ---
ADMINER_PORT=8081

# --- PIHOLE CONFIG ---
PIHOLE_HTTP_PORT=8082
PIHOLE_WEBPASSWORD=change-this-now
TZ=Asia/Manila
```

## Usage

Start the stack:
```
docker compose up -d
```

Check running services:
```
docker ps
```

## Access (initial)

| Service |	URL |
| --- | --- |
| Vaultwarden	| http://localhost:8080 |
| Gitea	| http://localhost:3000 |
| Wiki.js	| http://localhost:3001 |
| Adminer	| http://localhost:8081 |
| Pi-hole	| http://localhost:8082/admin |

## Local Tooling

Before working with encrypted .env files, ensure required tools are installed on your machine.

Required Tools
-	git — version control
-	sops — encryption/decryption of .env files
-	age — key management for SOPS

### Tool Check Script

A helper script is included to verify that all required tools are installed.

#### Usage for tool-check.sh 

Make the script executable:
```
chmod +x tool-check.sh
```

Run it:
```
./tool-check.sh
```

#### Purpose

This script ensures your local environment is ready to:
-	clone repositories from Gitea
-	decrypt .env files using SOPS
-	manage encryption keys with age

## Planned Setup

-	Private DNS via Pi-hole:
-	vault.home.arpa
-	gitea.home.arpa
-	wiki.home.arpa
-	Reverse proxy via Caddy:
-	clean subdomain-based routing
-	no exposed ports

## Philosophy

This stack is designed to be:
-	portable — works on any VPS or local machine
-	minimal — only essential services
-	composable — easy to extend
-	private-first — no public exposure required

## Notes

-	.env files stored in Gitea should be encrypted using sops + age
-	SOPS and age are expected to be installed locally (not in Docker)
-	Pi-hole will act as the DNS backbone for private service discovery

## Next Steps

-	Add Caddy reverse proxy
-	Configure private DNS (*.home.arpa)
-	Integrate Tailscale for remote access
