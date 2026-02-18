$env:DOCKER_API_VERSION="1.45"
$env:DOCKER_HOST="npipe:////./pipe/docker_engine"
Write-Host "Set DOCKER_API_VERSION to $env:DOCKER_API_VERSION"
Write-Host "Set DOCKER_HOST to $env:DOCKER_HOST"

# Run Terraform
terraform init
terraform apply
