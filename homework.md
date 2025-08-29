# 🚀 Homework: Spin Up a Local Kubernetes Cluster with Mini Services

## 🧠 Objective

Get hands-on experience running a realistic multi-service application on a **local Kubernetes cluster using Minikube**.

You'll:
- Set up a working local cluster
- Deploy multiple interrelated services
- Learn to connect them via internal Kubernetes networking
- Test exposure, logs, scaling, and cluster tools

---

## 🧰 Requirements

1. ✅ Install [Minikube](https://minikube.sigs.k8s.io/docs/start/)
2. ✅ Install [kubectl](https://kubernetes.io/docs/tasks/tools/)
3. ✅ Create a GitHub repo or workspace folder with:
    - All deployment manifests (YAML)
    - Any scripts used
    - A short README with setup steps
---

## 🧱 Your Deployable Service Stack

Choose and deploy at least **1–5 services** from the list below. Mix a frontend, an API/gateway, a backend service, and a DB.

| Role | Docker Image | Description |
|------|--------------|-------------|
| 🌐 **Frontend** | `nginxdemos/hello` | Simple UI over HTTP served via NGINX |
| 🧠 **Echo API** | `traefik/whoami` or `kennethreitz/httpbin` | Dummy service for HTTP calls |
| 🚪 **API Gateway** | `nginx` or `traefik` | Reverse proxy for routing to backends |
| 🔐 **Auth Service** | `bitnami/oauth2-proxy` or `ory/oathkeeper` | Token or fake login/auth handler |
| 👤 **User Service** | `ghcr.io/dexidp/dex` | OpenID/fake identity service |
| 🛢️ **Database** | `postgres:15` or `mongo:6` | Choose either SQL or NoSQL DB |
| 📊 **Monitoring UI** | `grafana/grafana` | Explore metrics/logs if desired |
| 📦 **Cache** | `redis:7` | Useful for simulating sessions/cache |
| 🧰 **Debug Tools** | `nicolaka/netshoot` | Diagnostic pod (curl, dig, etc.)

---

## 🧪 Testing Checklist

Once deployed:
- [ ] Expose the app via `service` or Ingress
- [ ] Make a request that flows through your gateway
- [ ] Confirm you can see pod logs (`kubectl logs`)
- [ ] Try scaling a pod

---

## 📤 What to Submit

- A GitHub repo with:
  - YAML manifests
  - Working `README.md` with:
    - Setup steps
    - How to test your app stack
    - Screenshots or terminal output (`kubectl get all`)

---

## 📦 Optional Bonus Features

- [ ] Add `livenessProbe` and `readinessProbe` to at least one service
- [ ] Use `resource limits` (CPU/memory) in at least one deployment
- [ ] Simulate a pod failure and confirm Kubernetes auto-heals it

---

## 🧠 Tips

- Explore `kubectl port-forward`, `minikube dashboard`, and `kubectl exec`

---

## ⏳ Deadline

🗓️ Aug 5

---

## 🎯 Goal

Learn how to structure, deploy, expose, and debug microservices in Kubernetes. This exercise mirrors what we do in our real environments, but lets you explore it in a safe, local playground.

Happy hacking! 🧪🐳

## Resources

- [Minikube Documentation](https://minikube.sigs.k8s.io/docs/)
- [Boot.dev Kubernetes Course](https://boot.dev/course/kubernetes)
- [Kubernetes Documentation](https://kubernetes.io/docs/home/)
