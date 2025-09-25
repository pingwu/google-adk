# Google ADK Marketing Agent Framework

A **Docker-first implementation** of Google's official Agent Development Kit (ADK). This project provides a containerized environment for running Google ADK agents without requiring local Python installation, following the official [ADK Quickstart Guide](https://google.github.io/adk-docs/get-started/quickstart/).

## 🎯 **What This Is**

- ✅ **Official Google ADK** - Uses Google's native Agent Development Kit with `adk web` command
- ✅ **Docker-Only Setup** - No Python installation needed on your machine
- ✅ **Quickstart Example** - Implements the official weather/time agent from Google's documentation
- ✅ **Educational-Friendly** - Reliable for classroom demonstrations
- ✅ **5-Minute Setup** - From clone to working agent

## ⚡ **Quick Start**

### Prerequisites
- Docker Desktop installed and running
- Google AI Studio API key ([Get yours here](https://aistudio.google.com/app/apikey))
- Gemini CLI installed ([Installation guide](https://ai.google.dev/gemini-api/docs/cli)) *(optional)*

### 1. Clone and Configure
```bash
git clone https://github.com/your-username/google-adk.git
cd google-adk

# Copy environment template
cp .env.example .env

# Edit .env and add your API key:
# GOOGLE_API_KEY=your-actual-api-key-here
```

### 2. Run the ADK Web Interface
```bash
# Start the containerized ADK server
docker compose up --build

# Access the web interface
# Open: http://localhost:8080
```

### 3. Using the Web Interface
1. **Select Agent**: Choose "weather_time_agent" from the dropdown menu
2. **Start Chatting**: Try these example queries:
   - "What's the weather in New York?"
   - "What time is it in New York?"
   - "Tell me both the weather and time in New York"
3. **View Events**: Check the "Events" tab to see function calls and responses
4. **Interactive Development**: Modify code in `multi_tool_agent/agent.py` and see changes immediately

## 🏗️ **Project Structure**

Following Google's official ADK structure:

```
google-adk/
├── README.md                    # This file
├── docker-compose.yml           # Docker orchestration
├── Dockerfile                   # Container setup with ADK
├── .env.example                # Environment template
├── .env                        # Your API key (git ignored)
├── requirements.txt            # Python dependencies (google-adk)
├── multi_tool_agent/           # Official ADK agent structure
│   ├── __init__.py            # Python package file
│   ├── agent.py               # Agent with weather/time tools
│   └── .env                   # Agent-specific environment
└── examples/
    ├── marketing_scenarios.md  # Additional example queries
    └── gemini-cli-demo.md     # Customization examples
```

## 🔧 **How It Works**

This project runs the official `adk web` command inside a Docker container:

1. **Container Setup**: Installs `google-adk` Python package
2. **Agent Structure**: Creates proper directory structure with `multi_tool_agent/`
3. **Web Server**: Runs `adk web --host 0.0.0.0` to accept external connections
4. **Port Mapping**: Maps container port 8000 to localhost:8080
5. **Volume Mounting**: Mounts agent code for live development

## 🎓 **For Educators**

### Live Demo Flow
1. **Launch**: `docker compose up --build` (30 seconds)
2. **Access**: Open http://localhost:8080
3. **Select**: Choose "weather_time_agent" from dropdown
4. **Demo**: Ask about weather and time in New York
5. **Inspect**: Show the Events tab for function call details

### Development Workflow
- **Live Coding**: Edit `multi_tool_agent/agent.py` and see changes immediately
- **No Rebuilds**: Volume mounting means instant updates
- **Real AI**: Connects to actual Google Gemini API
- **Debug Tools**: Built-in events tracking and latency monitoring

## 🔧 **Troubleshooting**

### Common Issues

**"No agents found" or empty dropdown:**
- Ensure `multi_tool_agent/` contains both `__init__.py` and `agent.py`
- Check that `.env` file exists with valid `GOOGLE_API_KEY`
- Restart container: `docker compose restart`

**"ERR_EMPTY_RESPONSE" at localhost:8080:**
- Container likely binding to 127.0.0.1 instead of 0.0.0.0
- This is fixed in our Dockerfile with `--host 0.0.0.0`

**API key errors:**
1. Get your key: https://aistudio.google.com/app/apikey
2. Edit `.env` file: `GOOGLE_API_KEY=your-key-here`
3. Restart: `docker compose restart`

**Container won't start:**
- Check Docker Desktop is running
- Try: `docker compose down && docker compose up --build`

### Verification Commands
```bash
# Check container status
docker compose ps

# View logs
docker compose logs

# Test connectivity
curl -I http://localhost:8080
```

## 📚 **Technical Details**

### Docker Configuration
- **Base Image**: `python:3.11-slim`
- **ADK Installation**: Via `pip install google-adk`
- **Port Binding**: Container runs on 0.0.0.0:8000, mapped to localhost:8080
- **Volume Mounts**: Live code mounting for development

## Agent Details

- **Agent Name:** `weather_time_agent`
- **File Location:** `multi_tool_agent/agent.py`
- **Tools:**
    - `get_weather(city: str)`: Retrieves the weather for a given city.
    - `get_current_time(city: str)`: Retrieves the current time for a given city.

## 🚀 **Next Steps**

### Customization with Gemini CLI *(Optional)*
```bash
# Generate new agent tools
gemini generate "Create a marketing analysis tool for the ADK agent"

# Modify existing agent
gemini chat --model gemini-2.0-flash
```

### Adding More Cities
Edit `multi_tool_agent/agent.py` to support additional cities in the weather and time functions.

### Deployment
The containerized setup makes deployment straightforward:
- **Development**: Current Docker Compose setup
- **Production**: Deploy container to cloud platforms
- **Scaling**: Use orchestration platforms like Kubernetes

---

## 🎯 **Success Criteria**

✅ **Agent appears in dropdown menu**
✅ **Weather queries return mock data for New York**
✅ **Time queries return current time with timezone**
✅ **Events tab shows function calls and responses**
✅ **Live code editing works without container restart**

**Built following Google's official ADK Quickstart Guide - simple, reliable, and educational.**