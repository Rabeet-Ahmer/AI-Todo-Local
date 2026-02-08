
# Local Deployment of Todo Web App on Minikube
> Actual Application below
## Prerequisites
- [Minikube](https://minikube.sigs.k8s.io/docs/start/) installed
- [Helm](https://helm.sh/docs/intro/install/) installed
- [kubectl](https://kubernetes.io/docs/tasks/tools/) installed
- Docker images built for frontend and backend

### 1. Start Minikube
```bash
minikube start
```

### 2. Build Docker Images
```bash
# Build frontend image
cd frontend
docker build \
  --build-arg BETTER_AUTH_SECRET="your-secret-key" \
  --build-arg BETTER_AUTH_URL="http://localhost:3000" \
  --build-arg NEXT_PUBLIC_AUTH_URL="http://localhost:3000" \
  --build-arg NEXT_PUBLIC_API_URL="http://localhost:8000/api/v1" \
  --build-arg DATABASE_URL="your-database-url" \
  -t todo-frontend:latest .

# Build backend image
cd ../backend
docker build -t todo-backend:latest .
```

### 3. Load Images into Minikube
```bash
minikube image load todo-frontend:latest
minikube image load todo-backend:latest
```

### 4. Configure Helm Values
Update `ai-todo/values-local.yaml` with your environment variables:
- `secrets.data.DATABASE_URL` - PostgreSQL connection string for frontend
- `secrets.data.DATABASE_URL_ASYNC` - PostgreSQL connection string for backend (asyncpg)
- `secrets.data.BETTER_AUTH_SECRET` - JWT secret (must match frontend and backend)
- `secrets.data.JWT_SECRET_KEY` - Same as BETTER_AUTH_SECRET

### 5. Deploy with Helm
```bash
# Install the Helm chart
helm install ai-todo ./ai-todo -f ./ai-todo/values-local.yaml

# Or upgrade if already installed
helm upgrade ai-todo ./ai-todo -f ./ai-todo/values-local.yaml
```

### 6. Verify Deployment
```bash
# Check pod status
kubectl get pods -l "app.kubernetes.io/instance=ai-todo"

# Check services
kubectl get svc -l "app.kubernetes.io/instance=ai-todo"

# View logs
kubectl logs -l "app.kubernetes.io/component=frontend" -f
kubectl logs -l "app.kubernetes.io/component=backend" -f
```

### 7. Access the Application

Since `NEXT_PUBLIC_*` environment variables are baked into the Next.js build at compile time, we use port-forwarding to make services accessible at the expected URLs:

```bash
# Port-forward frontend to localhost:3000
kubectl port-forward svc/ai-todo-frontend 3000:80

# Port-forward backend to localhost:8000 (in a separate terminal)
kubectl port-forward svc/ai-todo-backend 8000:8000
```

Now access the application:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000/api/v1
- **Health Check**: http://localhost:8000/health

### Helm Chart Structure

```
ai-todo/
├── Chart.yaml              # Chart metadata
├── values.yaml             # Default values
├── values-local.yaml       # Local/Minikube overrides
└── templates/
    ├── _helpers.tpl        # Template helpers
    ├── frontend-deployment.yaml
    ├── frontend-service.yaml
    ├── backend-deployment.yaml
    ├── backend-service.yaml
    ├── secrets.yaml        # Database & JWT secrets
    ├── serviceaccount.yaml
    ├── ingress.yaml        # Optional ingress
    ├── hpa.yaml            # Horizontal Pod Autoscaler
    ├── NOTES.txt           # Post-install notes
    └── tests/
        └── test-connection.yaml
```

### Useful Commands

```bash
# Uninstall the release
helm uninstall ai-todo

# Check Helm release status
helm status ai-todo

# List all releases
helm list

# Render templates without installing (debug)
helm template ai-todo ./ai-todo -f ./ai-todo/values-local.yaml

# Stop minikube
minikube stop
```
---

# Actual Todo Web App

A full-stack todo application with Next.js frontend and FastAPI backend, integrated with Better Auth for authentication.

## Architecture

This application uses a hybrid authentication approach:
- **Better Auth** handles user registration, login, password hashing, and JWT token generation
- **FastAPI** validates JWT tokens and handles business logic (todos CRUD)
- Both connect to the same PostgreSQL database with shared JWT secret

## Environment Variables

### Frontend (.env.local)
```bash
# Better Auth Configuration
BETTER_AUTH_URL="http://localhost:3000"
BETTER_AUTH_SECRET="super-secret-key-123"

# Database (shared with Better Auth and FastAPI)
DATABASE_URL="postgresql://user:pass@localhost:5432/todoapp"

# FastAPI Backend
NEXT_PUBLIC_API_URL="http://localhost:8000"
NEXT_PUBLIC_AUTH_URL="http://localhost:3000"
```

### Backend (.env)
```bash
# JWT Configuration (MUST match Better Auth's secret)
JWT_SECRET_KEY="super-secret-key-123"

# Database (shared with Better Auth)
DATABASE_URL="postgresql://user:pass@localhost:5432/todoapp"

# CORS Configuration
CORS_ORIGINS="http://localhost:3000,http://localhost:3001"
```

## Quick Start

### Prerequisites
- Node.js 18+
- Python 3.13+
- PostgreSQL database

### Frontend Setup
```bash
cd frontend
npm install
npm run dev
```

### Backend Setup
```bash
cd backend
python -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate
pip install uv
uv pip install -r requirements.txt
uvicorn app.main:app --reload
```

## Features

- User authentication with Better Auth
- Todo management with CRUD operations
- JWT token validation between stacks
- Real-time data synchronization
- Error handling with toast notifications
- Responsive UI with shadcn components

## Project Structure

```
Phase2/
├── frontend/           # Next.js 16 application
│   ├── app/            # App Router pages
│   ├── components/     # React components
│   ├── lib/            # Utilities and API client
│   ├── hooks/          # Custom React hooks
│   └── actions/        # Server Actions
└── backend/            # FastAPI application
    ├── app/
    │   ├── api/        # API routes (v1)
    │   ├── models/     # SQLModel database models
    │   ├── schemas/    # Pydantic schemas
    │   ├── services/   # Business logic
    │   └── core/       # Core utilities
```

## API Endpoints

- `POST /api/auth/` - Better Auth endpoints
- `GET /api/v1/todos` - Get user's todos
- `POST /api/v1/todos` - Create a new todo
- `PATCH /api/v1/todos/{id}` - Update a todo
- `DELETE /api/v1/todos/{id}` - Delete a todo
- `GET /health` - Health check endpoint

## Error Handling

The application includes comprehensive error handling:
- Custom exception classes for different error types
- Global exception handlers in FastAPI
- Toast notifications for API failures
- Session expiry handling with automatic redirects
- Error boundaries for React components
