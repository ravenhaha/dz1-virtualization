# Homework 2 Submission (Containerization Basics)

## 1) Required files

- `Dockerfile`
- `.dockerignore`

## 2) Build command

```bash
docker build -t <your_login>/frontend:<semver> -t <your_login>/frontend:latest .
```

Command used for validation:

```bash
docker build -t kiril/frontend:1.0.0 -t kiril/frontend:latest .
```

Result: build completed successfully.

## 3) Run command

```bash
docker run --rm -p 8080:80 <your_login>/frontend:<semver>
```

Command used for validation:

```bash
docker run --rm -d --name frontend-hw2 -p 8080:80 kiril/frontend:1.0.0
```

## 4) Availability check

```bash
curl http://localhost:8080
```

Result: HTML page returned from Nginx (`HTTP 200`).

## 5) Optional image size check

```bash
docker images kiril/frontend
```

Observed size:

- `kiril/frontend:1.0.0` -> `73.6MB` (content size: `21MB`)
- `kiril/frontend:latest` -> `73.6MB` (content size: `21MB`)
