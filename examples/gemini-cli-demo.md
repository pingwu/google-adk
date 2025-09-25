# Gemini CLI Demo - Customizing Your Marketing Agent

## Prerequisites
1. Install Gemini CLI: [Installation Guide](https://ai.google.dev/gemini-api/docs/cli)
2. Configure with your API key: `gemini auth`
3. Marketing agent running: `make up`

## Live Demo Scenarios

### Scenario 1: Add Email Marketing Analysis Tool

```bash
# Use Gemini CLI to generate new tool code
gemini generate "Create a Python function for the Google ADK marketing agent that analyzes email marketing campaign performance. Include metrics like open rate, click rate, conversion rate, and provide actionable recommendations."
```

**Expected Output:** Python code for email marketing analysis tool

**Next Steps:**
1. Copy generated code into `src/marketing_agent.py`
2. Add the new tool to the agent's tools list
3. Agent automatically picks up changes (no rebuild needed!)

### Scenario 2: Industry-Specific Customization

```bash
# Customize for e-commerce
gemini chat --model gemini-2.0-flash
```

**Chat Prompts:**
```
User: "Modify the marketing agent to specialize in e-commerce analytics. Focus on shopping cart abandonment, product recommendation engines, and seasonal campaign optimization."

User: "Add tools for analyzing Amazon advertising performance and Google Shopping campaigns."
```

### Scenario 3: Create New Marketing Scenarios

```bash
# Generate scenarios for your business
gemini generate "Create 5 realistic marketing scenarios for a B2B SaaS company selling project management software. Include specific metrics and challenges."
```

**Demo Flow:**
1. Generate scenarios with Gemini
2. Add them to `examples/marketing_scenarios.md`
3. Test with the marketing agent
4. Show live results

## Advanced Gemini Integration

### Automated Agent Enhancement
```bash
# Create a script that uses Gemini to continuously improve the agent
gemini generate "Write a Python script that uses Gemini API to automatically enhance a marketing agent based on user feedback and usage patterns."
```

### Industry Template Generator
```bash
# Generate templates for different industries
gemini generate "Create a configuration template for adapting the Google ADK marketing agent to different industries: retail, healthcare, financial services, and education."
```

## Live Demo Script for Educators

### Phase 1: Basic Demo (5 minutes)
1. **Start Agent:** `make up` (30 seconds)
2. **Access UI:** Open http://localhost:8080 (30 seconds)
3. **Run Scenario:** Use one from marketing_scenarios.md (2 minutes)
4. **Show Results:** Demonstrate agent response (2 minutes)

### Phase 2: Gemini Customization (10 minutes)
1. **Open Terminal:** Show Gemini CLI (1 minute)
2. **Generate Enhancement:** Use Scenario 1 above (3 minutes)
3. **Live Edit:** Modify agent code in real-time (3 minutes)
4. **Test Enhancement:** Show new functionality (3 minutes)

### Phase 3: Student Interaction (15 minutes)
1. **Student Suggestions:** Ask for customization ideas (5 minutes)
2. **Live Generation:** Use Gemini to implement suggestions (5 minutes)
3. **Test & Iterate:** Show immediate results (5 minutes)

## Troubleshooting Gemini CLI

**"Command not found: gemini"**
1. Install Gemini CLI: Follow [installation guide](https://ai.google.dev/gemini-api/docs/cli)
2. Add to PATH: `export PATH=$PATH:/path/to/gemini`
3. Test: `gemini --version`

**"Authentication failed"**
1. Configure API key: `gemini auth`
2. Use same key as in .env file
3. Test: `gemini generate "Hello world"`

**"Rate limit exceeded"**
1. Wait 60 seconds between requests
2. Use shorter prompts
3. Consider upgrading API quota

## Educational Value

**Learning Objectives:**
- **AI-Assisted Development:** See how AI tools enhance coding
- **Real-time Customization:** Modify running applications
- **Google Ecosystem Integration:** ADK + Gemini working together
- **Practical Applications:** Marketing use cases students can relate to

**Perfect For:**
- Marketing students learning AI tools
- Educators demonstrating AI integration
- Business professionals exploring automation
- Anyone wanting to customize Google AI agents

---

**Demo Tip:** Always have a backup scenario ready in case of API issues during live presentations!