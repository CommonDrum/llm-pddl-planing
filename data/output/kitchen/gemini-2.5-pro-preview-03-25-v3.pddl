```pddl
(define (domain kitchen)
  (:requirements :strips :typing :numeric-fluents :action-costs)

  (:types
    item - object ;; Define a basic type for items that can be manipulated
  )

  (:predicates
    (available ?obj - item) ;; Predicate indicating an item is available to be taken
    (holding ?obj - item)   ;; Predicate indicating the agent is holding an item
    (is_toasted ?obj - item) ;; Predicate indicating an item (specifically bread) has been toasted
    (dummy)                 ;; Dummy predicate from the initial state template
  )

  (:functions
    (total-cost) - number ;; Function to track the total cost of actions
  )

  ;; Action to take an available item
  (:action take
    :parameters (?obj - item)
    :precondition (and (available ?obj))
    :effect (and
              (holding ?obj)
              (not (available ?obj))
              (increase (total-cost) 1) ;; Assume a cost of 1 for taking an item
            )
  )

  ;; Action to use the toaster on the bread
  ;; This assumes 'bread' is a specific object instance that can be toasted.
  ;; It requires holding the bread and that it is not already toasted.
  (:action use-toaster
    :parameters (?b - item) ;; Parameterize the bread object
    :precondition (and
                    (holding ?b)
                    ;; We infer from context that only 'bread' object can be toasted.
                    ;; A more robust domain might use a predicate like (is_toastable ?b)
                    ;; For now, we rely on the problem instance defining 'bread' correctly.
                    (not (is_toasted ?b))
                 )
    :effect (and
              (is_toasted ?b)
              (increase (total-cost) 1) ;; Assume a cost of 1 for using the toaster
            )
  )
)
```