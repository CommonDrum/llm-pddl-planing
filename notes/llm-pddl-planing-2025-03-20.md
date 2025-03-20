# Experiments

### 1 

Idea that came into my mind is to tell the llm to add comments for each action. Making the models explain what are they doing can help improving the details that the models get wrong.
https://cloud.google.com/discover/what-is-prompt-engineering

### 2 

Implementing simple 'agentic' workflow might also be helpful. For example the model checking the output against the traces again and pointing out the flaws and then implementing fixes for those flawes. This should be easy as langgraph has "workflows" that would be ideal for this implementation.

### 3

Using "Reasoning models" this is similar idea to the experiment NO.2. Those models proved effective in taking in deeper details of problems presented. So in this case they might also 'reason' out some of the details that could be deduced from the context but are not presented directly.



## Today

I decided to do a revamp of the app. File management is now separate and main file does not look like spagetthi anymore. It will be esier to work with now. 

#TODO: I need to fix the save method for the file management for it to generate the files that it uses for saving 
