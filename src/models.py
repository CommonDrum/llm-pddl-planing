from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek


#REMEMBER: Deepseek has discounts after 4:30 PM!
deepseek = os.environ["DEEPSEEK_API_KEY"]

MODELS = {
    "llama3.2:3b": ChatOllama(
        model="llama3.2:3b", 
        base_url="http://host.docker.internal:11434"),
    "deepseekV3": ChatDeepSeek(
        model="deepseek-chat",
        temperature=0,
        max_retries=2),
    "deepseekR1": ChatDeepSeek(
        model="deepseek-reasoner",
        temperature=0,
        max_retries=2)
} 
