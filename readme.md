# Week 3 Assignment: Container Orchestration, Scaling, and Load Balancing

## 📌 Objective
This project demonstrates container orchestration with **Docker Compose** and **Docker Swarm**, focusing on:
- ✅ Building a multi-container microservices application  
- ✅ Implementing container scaling with replicas and resource limits  
- ✅ Configuring load balancing with **NGINX**  
- ✅ Testing failover and recovery scenarios  
- ✅ Monitoring containers using **cAdvisor**  

---

## 📂 Project Structure
microservices-app/
├── api/
│ ├── Dockerfile
│ └── app.py
├── web/
│ ├── Dockerfile
│ └── index.html
├── docker-compose.yml
├── nginx.conf
├── test-scaling.sh
├── test-resilience.sh
└── README.md

---

## ⚙️ Services Overview
- **API (Flask Service)** – Provides REST endpoints (`/api/health`, `/api/data`)  
- **Web** – Simple frontend service  
- **Postgres** – Database for persistence  
- **Redis** – Cache for optimization  
- **NGINX** – Load balancer for distributing traffic across API replicas  
- **cAdvisor** – Container monitoring  

---

## 🚀 Getting Started

### 1. Clone Repository
```bash
git clone https://github.com/your-username/microservices-app.git
cd microservices-app

2. Start Application
docker-compose up -d

3. Access Services

API: http://localhost/api/data

Health Check: http://localhost/health

cAdvisor Metrics: http://localhost:8080

⚖️ Load Balancing with NGINX

The nginx.conf file configures least_conn load balancing:

upstream api_backend {
    least_conn;
    server api:5000 max_fails=3 fail_timeout=30s;
}


NGINX distributes requests across all running API replicas.

📈 Scaling Tests

Run the scaling test script:

chmod +x test-scaling.sh
./test-scaling.sh


This will:

Start with 1 API replica

Scale to 3 replicas, then 5 replicas

Run Apache Bench (ab) load tests

Show request throughput (Requests per second)

Display container distribution across replicas

🔄 Resilience Tests

Run the resilience test script:

chmod +x test-resilience.sh
./test-resilience.sh


This will:

Start load test

Kill one API container mid-test

Verify that Docker automatically recovers the container

Show failed requests count

🐳 Docker Swarm Mode

Enable Swarm orchestration:

docker swarm init
docker stack deploy -c docker-compose.yml microservices
docker service scale microservices_api=5


Perform rolling updates:

docker service update --image api:v2 microservices_api

📊 Monitoring

Open cAdvisor in the browser:
👉 http://localhost:8080

View metrics such as:

CPU and memory usage per container

Network and disk I/O stats

Running/stopped containers