```pddl
(define (domain sokoban)
  (:requirements :strips :typing)
  (:types 
    type1 type2 type3 - object
  )
  (:predicates 
    (predicate1 ?f - type1)
    (predicate2 ?f - type1)
    (predicate3 ?from ?to - type1 ?dir - type2)
    (predicate4 ?box - type3 ?pos - type1)
    (at ?obj - (either type1 type3) ?pos - type1)
    (clear ?pos - type1)
  )
  (:action action1
    :parameters (?from ?to - type1 ?dir - type2)
    :precondition (and (predicate3 ?from ?to ?dir) (at ?from) (clear ?to))
    :effect (and (not (at ?from)) (at ?to) (clear ?from) (not (clear ?to)))
  (:action action2
    :parameters (?from ?to ?push_to - type1 ?dir - type2 ?box - type3)
    :precondition (and (predicate3 ?from ?to ?dir) (predicate3 ?to ?push_to ?dir) 
                   (at ?from) (predicate4 ?box ?to) (clear ?push_to))
    :effect (and (not (at ?from)) (at ?to) (not (predicate4 ?box ?to)) 
             (predicate4 ?box ?push_to) (clear ?from) (not (clear ?push_to))))
)
```