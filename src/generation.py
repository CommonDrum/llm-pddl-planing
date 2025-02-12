from langchain_core.prompts import PromptTemplate
from langchain_core.language_models import BaseChatModel
from langchain_ollama.llms import OllamaLLM
from langchain_deepseek import ChatDeepSeek

@dataclass
class Config:
    model: BaseChatModel
    model_name: str = "llama3.2:3b"
    base_url: str = "http://localhost:11434"
    template: PromptTemplate = PromptTemplate.from_template("{A}")


class DomainGenerator:

    def __init__(self):
        self.config.model_name = model_name
        self.llm = OllamaLLM(model=self.config.model_name) #Start with ollama but this shoud be changed
        self.prompt = template

