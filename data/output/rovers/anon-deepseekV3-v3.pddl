```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object - physobj
    store - physobj
    agent - physobj
    location - physobj
  )

  (:predicates
    (predicate14 ?x - physobj ?y - physobj)
    (predicate31 ?x - physobj)
    (predicate30 ?x - physobj)
    (predicate27 ?x - physobj)
    (predicate19 ?x - physobj)
    (predicate20 ?x - physobj)
    (predicate2 ?x - physobj ?y - physobj)
    (predicate25 ?x - physobj)
    (predicate26 ?x - physobj)
    (predicate28 ?x - physobj)
    (predicate1 ?x - physobj ?y - physobj)
    (predicate13 ?x - physobj)
    (predicate22 ?x - physobj ?y - physobj)
    (predicate7 ?x - physobj)
    (predicate4 ?x - physobj)
    (predicate6 ?x - physobj)
    (predicate3 ?x - physobj ?y - physobj ?z - physobj)
    (predicate5 ?x - physobj)
    (predicate29 ?x - physobj)
    (predicate24 ?x - physobj ?y - physobj)
    (predicate23 ?x - physobj ?y - physobj)
    (predicate12 ?x - physobj ?y - physobj)
    (predicate32 ?x - physobj)
    (predicate21 ?x - physobj ?y - physobj)
    (predicate9 ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
    (predicate8 ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
    (predicate10 ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
    (predicate11 ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
  )

  (:action action1
    :parameters (?obj - physobj ?from - physobj ?to - physobj)
    :precondition (and (predicate14 ?from ?to) (predicate1 ?obj ?from))
    :effect (and (not (predicate1 ?obj ?from)) (predicate1 ?obj ?to))
  
  (:action action2
    :parameters (?obj - physobj ?store - physobj ?loc - physobj)
    :precondition (and (predicate22 ?store ?obj) (predicate7 ?store) (predicate1 ?obj ?loc))
    :effect (and (not (predicate1 ?obj ?loc)) (predicate13 ?obj)))
  
  (:action action3
    :parameters (?obj - physobj ?store - physobj ?loc - physobj)
    :precondition (and (predicate22 ?store ?obj) (predicate7 ?store) (predicate13 ?obj))
    :effect (and (not (predicate13 ?obj)) (predicate1 ?obj ?loc))
  
  (:action action4
    :parameters (?obj - physobj ?store - physobj)
    :precondition (and (predicate22 ?store ?obj) (predicate7 ?store) (predicate1 ?obj ?loc))
    :effect (and (not (predicate1 ?obj ?loc)) (predicate13 ?obj))
  
  (:action action5
    :parameters (?obj - physobj ?agent - physobj ?target - physobj ?loc - physobj)
    :precondition (and (predicate24 ?agent ?obj) (predicate21 ?target ?loc) (predicate1 ?obj ?loc))
    :effect (and (predicate12 ?agent ?x)))
  
  (:action action6
    :parameters (?obj - physobj ?loc - physobj ?agent - physobj ?target - physobj ?x - physobj)
    :precondition (and (predicate24 ?agent ?obj) (predicate21 ?target ?loc) (predicate1 ?obj ?loc) (predicate12 ?agent ?x))
    :effect (and (predicate23 ?agent ?target)))
  
  (:action action7
    :parameters (?obj - physobj ?agent - physobj ?from - physobj ?to - physobj ?dest - physobj)
    :precondition (and (predicate24 ?agent ?obj) (predicate1 ?obj ?from) (predicate14 ?from ?to) (predicate14 ?to ?dest))
    :effect (and (not (predicate1 ?obj ?from)) (predicate1 ?obj ?to))
  
  (:action action8
    :parameters (?obj - physobj ?agent - physobj ?from - physobj ?to - physobj ?dest - physobj)
    :precondition (and (predicate24 ?agent ?obj) (predicate1 ?obj ?from) (predicate14 ?from ?to) (predicate14 ?to ?dest))
    :effect (and (not (predicate1 ?obj ?from)) (predicate1 ?obj ?to)))
  
  (:action action9
    :parameters (?obj - physobj ?agent - physobj ?target - physobj ?x - physobj ?from - physobj ?to - physobj)
    :precondition (and (predicate24 ?agent ?obj) (predicate23 ?agent ?target) (predicate12 ?agent ?x) (predicate1 ?obj ?from) (predicate14 ?from ?to))
    :effect (and (not (predicate1 ?obj ?from)) (predicate1 ?obj ?to)))
```