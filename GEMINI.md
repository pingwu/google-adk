# Gemini Workspace for Google ADK Marketing Agent

This document provides context for AI agents, like Gemini, working on this project.

## Project Overview

This project is a Docker-first implementation of Google's official Agent Development Kit (ADK). It provides a containerized environment for running Google ADK agents without requiring a local Python installation.

## Project Type

- **Type:** Dockerized Web Application
- **Framework:** Google Agent Development Kit (ADK)

## Key Technologies

- **Backend:** Python
- **Framework:** Google ADK
- **Containerization:** Docker, Docker Compose

## How to Run

1.  **Prerequisites:** Docker Desktop must be installed and running.
2.  **Environment:** Create a `.env` file from the `.env.example` template and add your `GOOGLE_API_KEY`.
3.  **Start the agent:**
    ```bash
    make up
    ```
    or
    ```bash
    docker compose up --build -d
    ```
4.  **Access the web interface:**
    [http://localhost:8080](http://localhost:8080)

## Docker Environment

The `docker-compose.yml` file defines the `marketing-agent` service. This service builds the Docker image using the `Dockerfile` in the root directory.

The environment is designed to be extensible. New agents and tools can be added to the `multi_tool_agent` directory, and they will be automatically loaded by the ADK framework thanks to the volume mount configured in the `docker-compose.yml` file.

To add new Python dependencies, add them to the `requirements.txt` file and rebuild the container with `make rebuild` or `docker compose up --build`.