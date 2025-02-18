from langchain_core.prompts import PromptTemplate
from langchain_core.language_models import BaseChatModel
from langchain_ollama.llms import OllamaLLM
from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek
from dataclasses import dataclass

@dataclass
class Output:
    model_name: str 
    prompt: str 
    anwser: str 


class DomainGenerator:
    def __init__(self, model_name: str = "llama3.2:3b", base_url: str = "http://localhost:11434"):
        self.model_name = model_name
        self.base_url = base_url
        self.models = {
            "ollama": ChatOllama(model=self.model_name, base_url=self.base_url)
        }
        self.llm = self.models["ollama"]
        self.prompt = PromptTemplate.from_template("""
                    You are a PDDL domain generator. Your only task is to take in action traces and initial state and deduce a compleate domain for a specific task.

                    YOU ARE A MACHINE ONLY GIVE RAW PDDL CODE NOTHING MORE!!!!

                    Action Traces:
                    '{actions}'

                    Initial State:
                    '{state}'

                    """)

    def generate(self, path_to_actions: str, path_to_init_state: str) -> str:
        with open(path_to_actions, 'r') as actions_file:
            actions = actions_file.read()
        
        with open(path_to_init_state, 'r') as init_state_file:
            init_state = init_state_file.read()

        messages = self.prompt.invoke({"actions": actions, "state": init_state})
        response = self.llm.invoke(messages) 
        f = open('test/output.txt', "x")
        f.write(response.content)
        f.close()

        return response.content

    def change_model(self, name: str, model: BaseChatModel = None):
        if model:
            self.models[name] = model
        self.llm = self.models[name]

    def change_prompt(self, prompt: PromptTemplate):
        self.prompt = prompt

if __name__ == "__main__":
    generator = DomainGenerator()
    output = generator.generate("test/obser.txt", "test/hyp.txt")

    print(output)

