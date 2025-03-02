# LLM PDDL Planning

This project uses various LLM models to generate PDDL domain files from observations and templates.

## Supported Models

- OpenAI models (gpt-3.5-turbo, gpt-4, gpt-4-turbo)
- Anthropic models (claude-3-haiku, claude-3-sonnet, claude-3-opus)
- Deepseek models (deepseekV3, deepseekR1)
- Ollama models (llama3.2:3b, llama3.2:8b, llama3.2:70b)

## Running Single Generation

To run a single generation with a specific model:

```
python .\src\generation.py "data/processed/blocks-world/block-words-aaai_p01_hyp-0_full/obs.dat" "data/processed/blocks-world/block-words-aaai_p01_hyp-0_full/template.pddl"
```

## Docker Setup

### Building the Docker Image

```
docker build -t symk-app .
```

### Running with Docker
#### TODO 
  Consider using dockercompse instead of very long docker run commands. Those commands here might not work because you have to activate the python virtual environment first LOOK INTO THAT.

#### Windows (PowerShell)

```powershell
# Create a .env file with your API keys first, then run:
docker run -v ${pwd}/data:/app/data --env-file .env -it symk-app python3 -m src.app

# To run with a specific model:
docker run -v ${pwd}/data:/app/data --env-file .env -it symk-app python3 -m src.app "claude-3-sonnet"
```

#### macOS/Linux

```bash
# Create a .env file with your API keys first, then run:
docker run -v $(pwd)/data:/app/data --env-file .env -it symk-app python3 -m src.app
```

### Environment Variables

Create a `.env` file in your project root with the following variables (add only the ones you need):

```
# OpenAI
OPENAI_API_KEY=your_openai_key

# Anthropic
ANTHROPIC_API_KEY=your_anthropic_key

# Deepseek
DEEPSEEK_API_KEY=your_deepseek_key

# Ollama (if not running on localhost:11434)
OLLAMA_BASE_URL=http://your-ollama-server:11434
```

### Manual Interactive Mode

To enter the container and run commands manually:

```bash
docker run -v $(pwd)/data:/app/data --env-file .env -it symk-app /bin/bash

# Inside the container
source env/bin/activate
python -m src.app
```

## Changing Default Model

The default model is set to "DeepseekV3" in the `DomainGenerator` class. To use a different model:

1. In Python code, use the `change_model` method:
   ```python
   generator = DomainGenerator()
   generator.change_model("claude-3-sonnet")
   ```

2. For CLI, you can modify the default in `generation.py`
