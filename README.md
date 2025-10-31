# Tailwind CSS Static Website

## 🚀 Quick Start

### Local Development
```bash
npm install
npm run dev
```

### Docker Development
```bash
docker build -t tailwind-app .
docker run -p 3000:3000 tailwind-app
```

### Docker Compose
```bash
docker-compose up --build
```

## 📦 CI/CD Pipeline

This project uses GitHub Actions for automatic:
- ✅ Code building and testing
- ✅ Docker image creation
- ✅ Automatic deployment to Docker Hub
- ✅ Health checks

### Setup Instructions:

1. **GitHub Secrets** (Repository Settings > Secrets):
   ```
   DOCKER_USERNAME=your-dockerhub-username
   DOCKER_PASSWORD=your-dockerhub-password
   ```

2. **Automatic Deployment**: 
   - Push to `main` branch triggers automatic deployment
   - Pull requests run tests only

## 🛠️ Available Scripts

- `npm run build` - Build CSS for production
- `npm run dev` - Build CSS in watch mode
- `docker build -t tailwind-app .` - Build Docker image
- `docker-compose up` - Run with docker-compose

## 🌐 Deployment

### Manual Deploy:
```bash
docker build -t your-username/tailwind-app .
docker push your-username/tailwind-app
```

### Auto Deploy:
Just push to main branch - GitHub Actions handles the rest!

## 📱 Live URL
After deployment, your app will be available at: `http://localhost:3000`

## 🔧 Project Structure
```
├── .github/workflows/     # CI/CD pipeline
├── scr/input.css         # Tailwind source
├── index.html            # Main HTML file
├── tailwind.config.js    # Tailwind config
├── Dockerfile           # Docker configuration
└── docker-compose.yml   # Docker Compose setup
```