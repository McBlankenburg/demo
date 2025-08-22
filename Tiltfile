# Tiltfile

k8s_context('minikube')

docker_build('ghcr.io/mcblankenburg/demo', '.')

k8s_yaml('k8s/deployment.yaml')
k8s_yaml('k8s/service.yaml')

k8s_resource('demo', port_forwards=8080)




# sudo dnf install tilt
# tilt up
# http://localhost:10350/



