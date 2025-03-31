# LLM PDDL Planning

This project uses various LLM models to generate PDDL domain files from observations and templates. It also includes tools for analyzing and comparing the generated PDDL domains against baseline domains.

## Project Structure

The project is organized into several components:

- **PDDL Generation** (`src/`) - Core tools for generating PDDL domains using various LLM models
- **PDDL Analysis** (`src/analysis/`) - Tools for analyzing and comparing generated PDDL domains
- **Data** (`data/`) - Contains processed domains, generated outputs, and analysis results
- **Scripts** - Helper scripts for running generation (`src/app.py`) and analysis (`run_analysis.py`)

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

## Running Analysis

After generating PDDL domains, you can analyze and compare them with baseline domains using the analysis tools:

```bash
# Run the analysis script
python3 run_analysis.py --processed data/processed --output data/output --results data/analysis/results

# For help and options
python3 run_analysis.py --help
```

You can also use the analysis module directly in your code:

```python
from src.analysis import compare_pddl_files

# Compare two PDDL files
results = compare_pddl_files(
    'data/processed/blocks-world/block-words_p01_hyp-1_full/domain.pddl', 
    'data/output/blocks-world/deepseekV3-v1.pddl'
)

print(f'Action coverage: {results.action_coverage:.2f}%')
print(f'Action similarity: {results.get_summary()["avg_action_similarity"]:.2f}%')
```
