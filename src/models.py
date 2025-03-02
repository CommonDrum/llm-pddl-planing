import os
from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek
from langchain_openai import ChatOpenAI
from langchain_anthropic import ChatAnthropic

OLLAMA_BASE_URL = os.getenv("OLLAMA_BASE_URL", "http://host.docker.internal:11434")

MODELS = {
    # Ollama models
    "llama3.2:3b": ChatOllama(
        model="llama3.2:3b", 
        base_url=OLLAMA_BASE_URL),
    "llama3.2:8b": ChatOllama(
        model="llama3.2:8b", 
        base_url=OLLAMA_BASE_URL),

    # Deepseek models
    "deepseekV3": ChatDeepSeek(
        model="deepseek-chat",
        temperature=0,
        max_retries=2),
    "deepseekR1": ChatDeepSeek(
        model="deepseek-reasoner",
        temperature=0,
        max_retries=2),
    
    # OpenAI models
    "gpt-4": ChatOpenAI(
        model="gpt-4",
        temperature=0),
    "gpt-3.5-turbo": ChatOpenAI(
        model="gpt-3.5-turbo",
        temperature=0),

    # Anthropic models
    "claude-3-opus": ChatAnthropic(
        model="claude-3-opus-20240229",
        temperature=0)
    
}
