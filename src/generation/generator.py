from dataclasses import dataclass
import os
import sys

# Import attempt with fallback
try:
    from langchain_core.prompts import PromptTemplate
    from models import MODELS
    from prompts import TEMPLATES
    DEPENDENCIES_AVAILABLE = True
except ImportError:
    DEPENDENCIES_AVAILABLE = False
    print("Warning: Required dependencies not found. Using mock generator.")

@dataclass
class Output:
    model_name: str 
    prompt: str 
    answer: str 

class DomainGenerator:
    def __init__(self, model_name: str = "deepseekV3", prompt_name :str ="v1"):
        self.name = model_name
        self.prompt_name = prompt_name
        
        if DEPENDENCIES_AVAILABLE:
            self.change_prompt(prompt_name)
            self.change_model(model_name)
        else:
            # Mock implementation when dependencies are not available
            self.llm = None
            self.prompt = None

    def generate(self, actions: str, init_state: str) -> Output:
        """Generate a PDDL domain based on actions and initial state."""
        if not DEPENDENCIES_AVAILABLE:
            # Return mock output
            return Output(
                model_name=self.name,
                prompt=self.prompt_name,
                answer="(define (domain MOCK)\n  (:requirements :strips)\n  (:predicates)\n  (:action mock-action\n    :parameters ()\n    :precondition ()\n    :effect ()\n  )\n)\n"
            )
            
        messages = self.prompt.invoke({"actions": actions, "state": init_state})
        response = self.llm.invoke(messages) 

        return Output(
            model_name=self.name,
            prompt=self.prompt_name,
            answer=response.content
        )

    def change_model(self, model_name: str):
        """Change the model used for generation."""
        if not DEPENDENCIES_AVAILABLE:
            self.name = model_name
            return
            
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
        """Change the prompt template used for generation."""
        if not DEPENDENCIES_AVAILABLE:
            self.prompt_name = prompt_name
            return
            
        if prompt_name in TEMPLATES:
            self.prompt = TEMPLATES[prompt_name]
            self.prompt_name = prompt_name
        else:
            available_templates = ", ".join(TEMPLATES.keys())
            print(f"Template '{prompt_name}' not found. Available templates: {available_templates}")
            print(f"Using 'v1' as fallback")
            self.prompt = TEMPLATES["v1"]
            self.prompt_name = "v1"

    def get_model_name(self):
        """Get the current model name."""
        return self.name

    def get_prompt_name(self):
        """Get the current prompt name."""
        return self.prompt_name
