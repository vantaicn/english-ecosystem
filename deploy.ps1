# ===== CONFIG =====
$IMAGE_NAME = "ai-vstep-backend"
$DOCKER_USER = "vantaicn"

# ===== BUILD =====
git checkout main
git pull origin main

$VERSION = git rev-parse --short HEAD
Write-Host "Deploy version: $VERSION"

# docker login

docker build -t ${DOCKER_USER}/${IMAGE_NAME}:${VERSION} .
docker tag ${DOCKER_USER}/${IMAGE_NAME}:${VERSION} `
           ${DOCKER_USER}/${IMAGE_NAME}:latest

docker push ${DOCKER_USER}/${IMAGE_NAME}:${VERSION}
docker push ${DOCKER_USER}/${IMAGE_NAME}:latest

# ===== DEPLOY =====
# cd $PROJECT_PATH &&
# docker compose pull ai-vstep-backend &&
# docker compose up -d --no-deps ai-vstep-backend &&
# docker image prune -f


# Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned

