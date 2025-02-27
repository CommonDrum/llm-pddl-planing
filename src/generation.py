from langchain_core.prompts import PromptTemplate
from langchain_core.language_models import BaseChatModel
from langchain_ollama.llms import OllamaLLM
from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek
from dataclasses import dataclass
import os
import sys

from models import MODELS
from prompts import PDDL_DOMAIN_PROMPT

@dataclass
class Output:
    model_name: str 
    prompt: str 
    anwser: str 

class DomainGenerator:
    def __init__(self, model_name: str = "llama3.2:3b"):
        self.llm = MODELS[model_name]
        self.prompt = PDDL_DOMAIN_PROMPT

    def generate(self, path_to_actions: str, path_to_init_state: str) -> str:
        with open(path_to_actions, 'r') as actions_file:
            actions = actions_file.read()
        
        with open(path_to_init_state, 'r') as init_state_file:
            init_state = init_state_file.read()

        messages = self.prompt.invoke({"actions": actions, "state": init_state})
        response = self.llm.invoke(messages) 

        os.makedirs('test', exist_ok=True)
        
        with open('test/output.txt', 'w') as f:
            f.write(response.content)

        return response.content

    def change_model(self, model_name: str):
        self.llm = MODELS[model_name]

    def change_prompt(self, prompt: PromptTemplate):
        self.prompt = prompt

if __name__ == "__main__":
    generator = DomainGenerator()

    action_traces_file = sys.argv[1]
    initial_state_file = sys.argv[2]

    output = generator.generate(action_traces_file, initial_state_file)

    print(output)

