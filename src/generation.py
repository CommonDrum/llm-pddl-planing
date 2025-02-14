from langchain_core.prompts import PromptTemplate
from langchain_core.language_models import BaseChatModel
from langchain_ollama.llms import OllamaLLM
from langchain_deepseek import ChatDeepSeek

@dataclass
class Output:
    model_name: str 
    prompt: str 
    anwser: str 

@dataclass
class Config:
    model: BaseChatModel
    model_name: str = "llama3.2:3b"
    base_url: str = "http://localhost:11434"
    template: PromptTemplate = PromptTemplate.from_template("{actions}, {state}")


class DomainGenerator:

    def __init__(self):
        self.config = Config()
        self.llm = OllamaLLM(model=self.config.model_name) #Start with ollama but this shoud be changed
        self.prompt = template
        self.actions = None
        self.init_state = None

    def generate(self, path_to_actions : str, path_to_init_state : str) -> Output:
        output = Output()
        output.model_name = self.config.model_name

        actions = open(path_to_actions)
        init_state = open(path_to_init_state)

        messages = self.prompt.invoke({"actions": actions, "state": init_state})
        response = self.llm.invoke(messages)

        output.prompt = messages.to_string()
        response = self.llm.invoke(messages)
        output.response = str(response)

        return response


    def change_model(self, model : BaseChatModel):
        self.llm = model

    def change_prompt(self, prompt : PromptTemplate):
        self.prompt = prompt


    def load_files(self, path_actions: str, path_init_state: str):
        pass
