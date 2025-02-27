# prompts.py
from langchain_core.prompts import PromptTemplate

PDDL_DOMAIN_PROMPT = PromptTemplate.from_template("""
DOMAIN SYNTAX HELPER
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
END OF DOMAIN HELPER

Action Traces:
{actions}

Initial State:
{state}

You are a PDDL domain generator. You were presented with a syntax helper for PDDL as well as initial state file and Action Traces of solved problem. Your task is to use this information to infer the domain for given problem and produce a complete domain for a specific task. Produce minimal domains to execute the tasks. Do not introduce elements that you cannot infer from the data provided.

DO NOT USE SYNTAX:
:problem
:objects
:init
:goal
:metric
:length
:serial
:parallel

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
