from langchain_core.prompts import PromptTemplate
from langchain_core.language_models import BaseChatModel
from langchain_ollama.llms import OllamaLLM
from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek
from dataclasses import dataclass
import os
import sys

from .models import MODELS
from .prompts import TEMPLATES

@dataclass
class Output:
    model_name: str 
    prompt: str 
    answer: str 

class DomainGenerator:
    def __init__(self, model_name: str = "deepseekV3", prompt_name :str ="v1"):
        self.change_prompt(prompt_name)
        self.change_model(model_name)

    def generate(self, actions: str, init_state: str) -> Output:

        messages = self.prompt.invoke({"actions": actions, "state": init_state})
        response = self.llm.invoke(messages) 

        return Output(
            model_name=self.name,
            prompt=self.prompt_name,
            answer=response.content
        )

    def change_model(self, model_name: str):
        if model_name in MODELS:
            self.llm = MODELS[model_name]
            self.name = model_name
        else:
            available_models = ", ".join(MODELS.keys())
            print(f"Model '{model_name}' not found. Available models: {available_models}")
            print(f"Using 'deepseekV3' as fallback")
            self.llm = MODELS["deepseekV3"]
            self.name = "deepseekV3"

    def change_prompt(self, prompt_name: str):
        if prompt_name in TEMPLATES:
            self.prompt = TEMPLATES[prompt_name]
            self.prompt_name = prompt_name
        else:
            available_models = ", ".join(TEMPLATES.keys())
            print(f"Template '{prompt_name}' not found. Available models: {available_models}")
            print(f"Using 'V1' as fallback")
            self.prompt = MODELS["v1"]
            self.prompt_name = "v1"

    def get_model_name(self):
        return self.name

    def get_prompt_name(self):
        return self.prompt_name
