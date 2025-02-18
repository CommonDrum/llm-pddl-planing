from langchain_core.prompts import PromptTemplate



PromptTemplate.from_template("""

You are a PDDL domain generator. Your only task is to take in action traces and initial state and deduce a compleate domain for a specific task.

Action Traces:
'{actions}'

Initial State:
'{state}'

""")

