from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek

MODELS = {
    "llama3.2:3b": ChatOllama(model="llama3.2:3b", base_url="http://host.docker.internal:11434"),
}
