import os
from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek
from langchain_openai import ChatOpenAI
from langchain_anthropic import ChatAnthropic
from langchain_core.rate_limiters import InMemoryRateLimiter
from langchain_google_genai import ChatGoogleGenerativeAI



OLLAMA_BASE_URL = os.getenv("OLLAMA_BASE_URL", "http://host.docker.internal:11434")

#Anthropic models have very low rate limits so we need to limit the requests
rate_limiter = InMemoryRateLimiter(
    requests_per_second=0.1,
    check_every_n_seconds=0.1,
    max_bucket_size=10,
)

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

    # Anthropic models
    "claude-3-7-sonnet": ChatAnthropic(
        model="claude-3-7-sonnet-20250219",
        temperature=0,
        max_retries=2,
        rate_limiter=rate_limiter),

    "claude-3-5-sonnet": ChatAnthropic(
        model="claude-3-5-sonnet-20241022",
        temperature=0,
        max_retries=2,
        rate_limiter=rate_limiter),
    # Google models

    "gemini-2.5-pro-preview-03-25": ChatGoogleGenerativeAI(
        model="gemini-2.5-pro-preview-03-25",
        temperature=0,
        max_tokens=None,
        timeout=None,
        max_retries=2,
    )
}
