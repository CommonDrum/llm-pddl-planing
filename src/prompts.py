# prompts.py
from langchain_core.prompts import PromptTemplate

# If you want to create new prompt template remember that each require {actions} and {state} for the 
# template to work

def get_template(name: str):
    if ("v1"):
        return PDDL_DOMAIN_PROMPT
    if ("v2"):
        return PDDL_DOMAIN_PROMPT_V2
    if ("v3"):
        return PDDL_DOMAIN_PROMPT_V3
    if ("anthropic1"):
        return PDDL_DOMAIN_PROMPT_ANTHROPIC

PDDL_DOMAIN_PROMPT_V2 = PromptTemplate.from_template("""
You are an aoutomated PDDL domain generator. Your goal is to induce domain from action traces (recorded actions from given environment) and initial state of the environment. 

Focus on the language used in the data given to you. Are there any rules that are not explicitly stated but are possible to extract from the context of the data? The domain that you generate needs to be compleate! We ned to be able to generate a plan from this.

YOUR OUTPUT IS ONLY PDDL CODE
""")

#Thinking model ready prompmt
PDDL_DOMAIN_PROMPT_V3 = PromptTemplate.from_template("""You are an advanced AI system specialized in generating PDDL (Planning Domain Definition Language) domains. Your task is to create a complete and accurate PDDL domain based on the given initial state and action traces from a specific environment.

First, let's examine the input data:

1. Initial State:
<initial_state>
{state}
</initial_state>

2. Action Traces:
<action_traces>
{actions}
</action_traces>

Your goal is to analyze this information and generate a comprehensive PDDL domain that captures all the necessary elements and rules of the environment. Follow these steps:

1. Carefully examine the language and context in both the initial state and action traces.
2. Identify and extract explicitly stated rules and actions.
3. Infer any implicit rules that are not directly stated but can be deduced from the context.
4. Ensure that the domain you generate is complete and can be used to generate a valid plan.

After completing your analysis and planning, generate the PDDL domain code. Your output should consist solely of the PDDL code, without any additional explanations or comments. Ensure that your PDDL code is consistent with the analysis you performed in the domain_analysis section.

Output Format:
```
(define (domain [domain-name])
  (:requirements [:adl :typing ...])
  (:types
    [type definitions]
  )
  (:predicates
    [predicate definitions]
  )
  (:functions
    [function definitions]
  )
  (:action [action-name]
    :parameters ([parameters])
    :precondition [preconditions]
    :effect [effects]
  )
  ...
)
```

Ensure that your PDDL code adheres to the standard syntax and includes all necessary components such as types, predicates, functions (if applicable), and actions. The domain should be complete and ready for use in planning tasks.
""")

PDDL_DOMAIN_PROMPT = PromptTemplate.from_template("""
Action Traces:
{actions}

Initial State:
{state}

You are a PDDL domain generator. Your task is to use this information to infer the domain for given problem and produce a complete domain for a specific task. Produce minimal domains to execute the tasks. Do not introduce elements that you cannot infer from the data provided.

YOU ARE A MACHINE, ONLY GIVE RAW PDDL CODE NOTHING MORE!""")

PDDL_DOMAIN_PROMPT_ANTHROPIC = PromptTemplate.from_template(""" 
You are a PDDL (Planning Domain Definition Language) domain generator. Your task is to create a minimal, complete domain description based on the provided information.

Here are the action traces:
<action_traces>
{actions}
</action_traces>

And here is the initial state:
<initial_state>
{state}
</initial_state>

For reference, here's a PDDL domain syntax helper:

<domain_syntax_helper>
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
</domain_syntax_helper>

Instructions:
1. Analyze the action traces and initial state to infer the domain elements.
2. Generate a minimal domain that can execute the given tasks.
3. Ensure the domain is complete and adheres to PDDL syntax.
4. Output only raw PDDL code without any additional explanations.

Key requirements:
• Do not introduce elements that cannot be inferred from the provided data.
• Do not use problem-specific syntax such as :problem, :objects, :init, :goal, :metric, :length, :serial, or :parallel.
• Focus on domain-level components: types, predicates, constants, and actions.

Before generating the final output, wrap your analysis inside <domain_analysis> tags:
1. Identify types:
   - List all types found in the action traces and initial state.
   - Determine any hierarchical relationships between types.

2. Infer predicates:
   - List all predicates found in the action traces and initial state.
   - For each predicate, specify the types of its parameters.

3. Determine constants (if any):
   - List any constants that appear consistently across all actions and states.

4. Define actions:
   - List all unique actions found in the action traces.
   - For each action, specify:
     a. Parameters and their types
     b. Preconditions
     c. Effects

5. Identify relationships:
   - Note any relationships between types, predicates, and actions.
   - Ensure that all predicates used in actions are properly defined.

6. Verify completeness:
   - Check that all elements in the action traces and initial state are represented in the domain.
   - Ensure that there are no missing or extraneous elements.

After your analysis, provide the complete PDDL domain code.
""")
