# LLM PDDL Action Model Inference

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT) Code supporting the MSc Thesis: "The Semantic Significance of Naming: Inferring PDDL Action Models with Large Language Models"[cite: 5]. This project investigates the ability of Large Language Models (LLMs) to infer PDDL action models (preconditions/effects) from action traces and initial states, focusing on the importance of meaningful action names[cite: 5, 6, 7].

## Features

* **PDDL Anonymization:** Generates mappings and anonymizes/deanonymizes PDDL domain/problem files.
* **LLM-based Domain Generation:** Uses LangChain to interact with various LLMs (DeepSeek, Claude, Google) to generate PDDL action definitions from examples. Supports configurable prompts.
* **Evaluation Framework:** Compares generated PDDL actions against ground truth using string similarity and provides analysis/visualization scripts. Includes custom regex-based PDDL parsing for comparison.

## Requirements

* Python 3.x (Developed with 3.13)
* Dependencies listed in `requirements.txt`
* API Keys for desired LLMs (DeepSeek, Anthropic, Google)

## Installation

1.  **Clone:** `git clone https://github.com/CommonDrum/llm-pddl-planing.git && cd llm-pddl-planing`
2.  **Create & Activate Env:** `python -m venv venv && source venv/bin/activate` (or equivalent for your OS)
3.  **Install Deps:** `pip install -r requirements.txt`

## Configuration

Primary configuration is done via the `.env` file in the project root. Create this file if it doesn't exist and add the following (or modify existing values):

```dotenv
# --- API Keys ---
DEEPSEEK_API_KEY=Your_DeepSeek_API_Key
ANTHROPIC_API_KEY=Your_Anthropic_API_Key
GOOGLE_API_KEY=Your_Google_API_Key

# --- Model & Prompt Selection ---
# Example: Choose model for generation (use identifiers from src/generation/models.py)
GENERATION_MODEL=claude-3-5-sonnet-20240620 
# Example: Choose prompt version (use identifiers from src/generation/prompts.py)
PROMPT_VERSION=PDDL_DOMAIN_PROMPT_V2 

# --- File Paths ---
# Adjust if your data structure differs from default /data/{input,output,anonymized}
INPUT_DIR=data/input
OUTPUT_DIR=data/output
ANON_DIR=data/anonymized 
# Add other necessary config variables...
