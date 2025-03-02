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
    def __init__(self, model_name: str = "DeepseekV3"):
        self.llm = MODELS[model_name]
        self.prompt = PDDL_DOMAIN_PROMPT
        self.name = model_name

    def generate(self, path_to_actions: str, path_to_init_state: str, output_path: str) -> str:
        with open(path_to_actions, 'r') as actions_file:
            actions = actions_file.read()
        
        with open(path_to_init_state, 'r') as init_state_file:
            init_state = init_state_file.read()
        
        messages = self.prompt.invoke({"actions": actions, "state": init_state})
        response = self.llm.invoke(messages) 
        
        if os.path.isdir(output_path) or output_path.endswith('/') or output_path.endswith('\\'):
            filename = "domain" + "_" + self.name + ".pddl"
            output_file = os.path.join(output_path, filename)
        else:
            output_file = output_path
        
        os.makedirs(os.path.dirname(output_file), exist_ok=True)
    
        with open(output_file, 'w') as f:
            f.write(response.content)
        
        return response.content

    def change_model(self, model_name: str):
        self.llm = MODELS[model_name]
        if self.llm:
            self.name = model_name

    def change_prompt(self, prompt: PromptTemplate):
        self.prompt = prompt

if __name__ == "__main__":
    generator = DomainGenerator()

    action_traces_file = sys.argv[1]
    initial_state_file = sys.argv[2]

    output = generator.generate(action_traces_file, initial_state_file)

    print(output)

