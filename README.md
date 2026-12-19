# To Do List Application With JWT Authorization
Add env variables(AI_API_KEY), generate open api ts files and create rsa certificates, [instructions below](#preparations):
## Quick Start
```sh
just start
```
### Docker
```sh
just docker-build
just docker-up
#or if you don't have just
docker compose build
docker compose up
```
### Kubernetes
```shell
just create-cluster
#check vault configuration if you are using cluster first time.
#apply all k8s files
just k8s-apply
# in 2 terminals
#port forwarding to backend port to 8080
just k8s-forward-traffic-backend
#check localhost:8080

#port forwarding to frontend port to 3000
just k8s-forward-traffic-frontend
#check localhost:3000

#port forwarding to grafana port to any port(for example: 3001)
just k8s-forward-traffic-grafana 3001
#check localhost:3001/grafana
# check if 3001 port is blocked
lsof -i :3001
```
### Raw
```shell
#install node and java using version managers or any package managers
nvm install v26.10.0
nvm use v26.10.0
#node -v -> v26.10.0
sdk install java 25-tem
sdk use java 25-tem
#sdk current java -> Current default java version 25-tem

just docker-db
just spring
```
### Check Scripts
```shell
just
```
## Access
| Name            | Host URL(require change)         | Nginx URL                   | Internal URL                   | Credentials     |
|-----------------|----------------------------------|-----------------------------|--------------------------------|-----------------|
| Swagger UI      | http://localhost:8080/swagger-ui | http://localhost/swagger-ui | http://backend:8080/swagger-ui | ------------    |
| Frontend(Nginx) | http://localhost:80              | http://localhost            | http://frontend:80             | ------------    |
| Backend API     | http://localhost:8080            | http://localhost/api        | http://backend:8080            | user / password |
| Auth endpoints  | http://localhost:8080/auth       | http://localhost/auth       | http://backend:8080/auth       | admin / admin   |
| PostgreSQL      | http://localhost:5432            | -----------------------     | sql:5432                       | user / mypass   |
| Prometheus      | http://localhost:9090            | -----------------------     | http://prometheus:9090         | ------------    |
| Grafana         | http://localhost:3000            | http://localhost/grafana    | http://grafana:3000            | admin / grafana |
| Loki            | http://localhost:3100/metrics    | -----------------------     | http://loki:3100/metrics       | ------------    |
### Host URL works only if you change "expose" to "ports" in the docker-compose.yml file:
expose: ["\<port\>"] --> ports: ["\<port\>:\<port\>"]
## Preparations
### RSA certificate
```shell
just create-rsa
#or if you don't have just
sh just/rsa.sh
```
### Environment variables
if you are using docker(for example - `just start`):
#### Docker
```shell
cp .env.example .env
#and change env variables in .env
```
#### k8s
Change env variable(AI_API_KEY) in `k8s/main/03-backend-secret.yaml`
### Open-API code generation
```shell
#Below you might need tweak something in docker-compose.yaml
#or just/generate.just openapi_url variable

#Run your services(you need everything except frontend)
just start
#or use docker-compose-main.yaml with backend build change
#target: prod -> prod-without-loki and uncomment 'ports: - 8080:8080'
#docker compose -f docker-compose-main.yaml build
#docker compose -f docker-compose-main.yaml up

#curl openapi.json and generate code using docker run orval
just generate
```
