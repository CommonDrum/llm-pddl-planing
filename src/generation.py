from langchain_core.prompts import PromptTemplate
from langchain_core.language_models import BaseChatModel
from langchain_ollama.llms import OllamaLLM
from langchain_ollama import ChatOllama
from langchain_deepseek import ChatDeepSeek
from dataclasses import dataclass
import os
import sys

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
                  

##### SYNTAX HELPER ########
(define (domain DOMAIN_NAME)
  (:requirements :strips :typing :equality)
  (:types
    type1
    type2 type3 - type1
  )
  (:predicates
    (predicate1 ?x - type1)
    (predicate2 ?x - type2 ?y - type3)
  )
  (:constants
    constant1 - type1
    constant2 - type2
  )
  (:action ACTION_NAME
    :parameters (?x - type1 ?y - type2)
    :precondition (and (predicate1 ?x) (predicate2 ?x ?y))
    :effect (and (predicate1 ?y) (not (predicate2 ?x ?y)))
  )
)
##### END OF HELPER #######

                Action Traces:
                    '{actions}'

                Initial State:
                    '{state}'                       

                You are a PDDL domain generator. You were presented with a syntax helper for PDDL as well as initial state file and Action Traces of solved problem. Your task is to use this information to infer the domain for givem problem ce a compleate domain for a specific task. Try to produce minimal domains to execute the tasks. Do not introduce elements that you cannot infer form the data provided. Remember that helper is not connected to the task other than for you to know the syntax.

                YOU ARE A MACHINE, ONLY GIVE RAW PDDL CODE NOTHING MORE!!!!
                    """)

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

    def change_model(self, name: str, model: BaseChatModel = None):
        if model:
            self.models[name] = model
        self.llm = self.models[name]

    def change_prompt(self, prompt: PromptTemplate):
        self.prompt = prompt

if __name__ == "__main__":
    generator = DomainGenerator()

    action_traces_file = sys.argv[1]
    initial_state_file = sys.argv[2]

    output = generator.generate(action_traces_file, initial_state_file)

    print(output)
