# Full-Stack Ruby on Rails on Kubernetes — Microservices Deployment

> Deploy a complete Rails + PostgreSQL application on a Kubernetes cluster as **two independent microservices**, wired together with **service discovery** and **ConfigMaps** — no hardcoded credentials, no hardcoded IPs.
>
> Built with **Ruby on Rails 7** + **PostgreSQL** + **Docker** + **Kubernetes (kind)**. Runs entirely on a local cluster — no cloud account required.

[![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)](https://www.docker.com/)
[![Ruby on Rails](https://img.shields.io/badge/Rails-7-CC0000?logo=rubyonrails&logoColor=white)](https://rubyonrails.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)](https://www.postgresql.org/)

---

## What This Is

Most "deploy to Kubernetes" tutorials stop at a single stateless container. This project goes one layer deeper: a **real two-tier app** (a Rails web frontend backed by a PostgreSQL database) deployed the way production teams actually do it — each tier as its own deployment, talking to each other over Kubernetes Services, with all configuration pulled out of the code and into a ConfigMap.

The interesting part isn't the app. It's the **plumbing**: how the frontend finds the database without knowing its IP address, and how the same configuration feeds both tiers from a single source of truth.

---

## Architecture

```
                  ┌──────────────────────────────────────────────────┐
                  │              Kubernetes Cluster (kind)             │
                  │                                                    │
   browser /      │   ┌──────────────────────────────────────────┐   │
   port-forward ─────▶│  app-svc           (NodePort  31111→3000) │   │
                  │   └──────────────────────────────────────────┘   │
                  │                      │                             │
                  │                      ▼                             │
                  │   ┌──────────────────────────────────────────┐   │
                  │   │  app-deployment    Rails  (port 3000)      │   │
                  │   │  tier: frontend                            │   │
                  │   └──────────────────────────────────────────┘   │
                  │            │ envFrom ▲                             │
                  │            │         │                             │
                  │            ▼         │                             │
                  │   ┌──────────────────┴───────────────────────┐   │
                  │   │  database-configmap                        │   │
                  │   │  POSTGRES_SVC / DB / USER / PASSWORD / PORT │   │
                  │   └──────────────────┬───────────────────────┘   │
                  │            ▲ envFrom  │                             │
                  │            │          ▼                             │
                  │   ┌──────────────────────────────────────────┐   │
                  │   │  database-svc      (ClusterIP  5432)       │   │
                  │   └──────────────────────────────────────────┘   │
                  │                      │                             │
                  │                      ▼                             │
                  │   ┌──────────────────────────────────────────┐   │
                  │   │  database-deployment   PostgreSQL (5432)   │   │
                  │   │  tier: backend                             │   │
                  │   └──────────────────────────────────────────┘   │
                  └──────────────────────────────────────────────────┘
```

The Rails app never knows the database's pod IP. It connects to the hostname `database-svc`, and Kubernetes' internal DNS resolves that name to whichever PostgreSQL pod is currently running.

---

## Project Structure

```
Ruby-on-Rails-over-Kubernetss/
│
├── elearning/                       # The Ruby on Rails application
│   ├── Dockerfile                   # ruby:3.0.3 + Node 24 + Yarn, runs commands.sh
│   ├── commands.sh                  # bundle install → db setup → rails server
│   ├── config/database.yml          # reads DB host/creds from ENV (the ConfigMap)
│   ├── app/  db/  config/  ...      # standard Rails app
│   └── ...
│
└── multiple_deployments/            # All Kubernetes manifests
    ├── configmap.yaml               # database-configmap — shared config
    ├── database.yaml                # PostgreSQL Deployment (backend tier)
    ├── database-svc.yaml            # ClusterIP Service for the database
    ├── app.yaml                     # Rails Deployment (frontend tier)
    └── app-svc.yaml                 # NodePort Service exposing the app
```

---

## How It Works (the concepts that matter)

**ConfigMap — configuration as a separate, shared resource.**
`configmap.yaml` holds the database host, port, name, user, and password. Both the database deployment and the Rails deployment pull every one of these values in with a single `envFrom`. Think of it like a sticky note of settings taped to the outside of the app rather than written into the source code — change the note once and both containers pick it up, with nothing rebuilt and no secrets baked into the image.

```yaml
# configmap.yaml — one source of truth for both tiers
data:
  POSTGRES_SVC: "database-svc"      # ← the DB's service name, used as the hostname
  POSTGRES_PORT: "5432"
  POSTGRES_DB: "elearning3_development"
  POSTGRES_USER: "postgres"
  POSTGRES_PASSWORD: "postgrespassword"
```

```yaml
# both app.yaml and database.yaml inject the whole ConfigMap as env vars
envFrom:
  - configMapRef:
      name: database-configmap
```

Rails then reads those env vars in `config/database.yml`:

```yaml
host:     <%= ENV['POSTGRES_SVC'] %>   # resolves to database-svc
database: <%= ENV['POSTGRES_DB'] %>
username: <%= ENV['POSTGRES_USER'] %>
password: <%= ENV['POSTGRES_PASSWORD'] %>
```

**Service discovery — why the app targets a name, not an IP.**
Pods are disposable. Restart the database and it comes back with a brand-new IP, which would break any frontend that memorized the old one. A Kubernetes **Service** gives the database a stable name (`database-svc`) that never changes. It's like calling a company's main phone number instead of an employee's personal cell — the number stays the same no matter who's actually answering today.

**ClusterIP vs NodePort — internal vs external doors.**
The database uses a **ClusterIP** Service: reachable only from inside the cluster, like an office intercom that doesn't dial out — exactly what you want for a database. The Rails app uses a **NodePort** Service: it opens port `31111` so you can reach the app from your own machine. (On a real cloud cluster you'd typically swap NodePort for a `LoadBalancer` to get a public IP.)

**Two tiers, two deployments.**
Frontend and backend are separate `Deployment` objects with their own labels (`tier: frontend` / `tier: backend`). They scale, update, and restart independently — the core idea behind microservices on Kubernetes.

---

## Quickstart

### Prerequisites

- [Docker](https://www.docker.com/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [kind](https://kind.sigs.k8s.io/) (or minikube / Docker Desktop / kubeadm)

### 1. Create a cluster

```bash
kind create cluster
kind get clusters          # verify it's up
```

### 2. Build and push the Rails image (optional)

The manifests reference a prebuilt image. To use your own, build from the `elearning/` directory, push to Docker Hub, then update the `image:` field in `app.yaml`.

```bash
cd elearning
docker build -t <your-dockerhub-username>/rails-k8s-app:latest .
docker login -u <your-dockerhub-username>
docker push <your-dockerhub-username>/rails-k8s-app:latest
```

### 3. Apply the ConfigMap first

Both deployments depend on it, so it has to exist before they start.

```bash
cd ../multiple_deployments
kubectl apply -f configmap.yaml
```

### 4. Deploy the database, then the app

```bash
# Backend tier
kubectl apply -f database.yaml
kubectl apply -f database-svc.yaml

# Frontend tier
kubectl apply -f app.yaml
kubectl apply -f app-svc.yaml
```

### 5. Verify everything is running

```bash
kubectl get pods
kubectl get deployments
kubectl get services
```

You're looking for both pods in `Running` state and both services listed.

### 6. Access the application

```bash
kubectl port-forward svc/app-svc --address 0.0.0.0 31111:3000
```

Then open **http://localhost:31111** in your browser.

---

## Useful Commands

```bash
# Watch pods come up live
kubectl get pods -w

# Inspect what a pod is actually doing
kubectl describe pod <pod-name>
kubectl logs <pod-name>

# Confirm the ConfigMap values landed inside the Rails container
kubectl exec -it <app-pod-name> -- env | grep POSTGRES

# Tear everything down
kubectl delete deployments,pods,services --all
```

---

## Tech Stack

| Layer | Choice |
|---|---|
| Frontend | Ruby on Rails 7 (`elearning` app, port 3000) |
| Database | PostgreSQL (`postgres:latest`) |
| Container runtime | Docker (`ruby:3.0.3` base + Node 24 + Yarn) |
| Orchestration | Kubernetes |
| Local cluster | kind |
| Frontend Service | NodePort (`31111` → `3000`) |
| Database Service | ClusterIP (`5432`, internal only) |
| Configuration | ConfigMap (`envFrom`) shared across both tiers |

---

## What I Learned

- Splitting an app into independently deployable **frontend and backend tiers** with separate Deployments
- Wiring tiers together through **Services and Kubernetes DNS** instead of hardcoded addresses
- Centralizing configuration and credentials in a **ConfigMap** consumed by multiple containers
- Choosing the right **Service type** for each tier — ClusterIP for internal-only, NodePort for external access
- Building a Rails image and the full **`kubectl apply` → verify → port-forward** deployment loop

---

## Notes

- The PostgreSQL deployment here uses the container's default storage, so data does not survive a pod restart. Adding a `PersistentVolumeClaim` is the natural next step toward a stateful, production-grade database.
- Credentials live in a ConfigMap for learning simplicity. In production these belong in a Kubernetes **Secret** (or an external secrets manager), not a ConfigMap.

---

*Built as part of a hands-on Kubernetes learning portfolio — taking a real multi-tier app from Docker image to a running cluster.*
