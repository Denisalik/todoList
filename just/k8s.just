# Create a minikube cluster with default resources
create-cluster:
    minikube start -p todoList
    kubectl get nodes

k8s-status:
    @kubectl get all -n main
    @kubectl get all -n obs

k8s-forward-traffic-backend:
    kubectl port-forward -n main service/backend-service 8080:8080

k8s-forward-traffic-frontend:
    kubectl port-forward -n main service/frontend-service 3000:80

k8s-forward-traffic-grafana port:
    kubectl port-forward -n obs service/grafana-service {{port}}:3000

k8s-apply:
    kubectl apply -f ./k8s/ -R

# Stop the cluster
stop-cluster:
    minikube stop -p todoList

# Delete the cluster
delete-cluster:
    minikube delete -p todoList
