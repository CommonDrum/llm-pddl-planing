```pddl
(define (domain sokoban)
  (:requirements :strips :typing)
  (:types 
    LOC DIR BOX - object
  )
  (:predicates 
    (at-robot ?f - LOC)
    (at ?f - LOC)
    (adjacent ?from ?to - LOC ?dir - DIR)
    (clear ?box - BOX ?pos - LOC)
    (at ?obj - (either LOC BOX) ?pos - LOC)
    (clear ?pos - LOC)
  )
  (:action move
    :parameters (?from ?to - LOC ?dir - DIR)
    :precondition (and (adjacent ?from ?to ?dir) (at ?from) (clear ?to))
    :effect (and (not (at ?from)) (at ?to) (clear ?from) (not (clear ?to)))
  (:action push
    :parameters (?from ?to ?push_to - LOC ?dir - DIR ?box - BOX)
    :precondition (and (adjacent ?from ?to ?dir) (adjacent ?to ?push_to ?dir) 
                   (at ?from) (clear ?box ?to) (clear ?push_to))
    :effect (and (not (at ?from)) (at ?to) (not (clear ?box ?to)) 
             (clear ?box ?push_to) (clear ?from) (not (clear ?push_to))))
)
```