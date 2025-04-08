```pddl
(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    type1 - object
    type2 - object
    type3 - object
    type4 - object
    type5 - object
  )
  
  (:predicates
    (predicate1 ?x - type2 ?y - type1)
    (predicate4 ?x - type5 ?y - type2)
    (predicate5 ?x - type4 ?y - type1)
    (predicate6 ?x - type1 ?y - type1)
    (predicate7 ?x - type3)
    (predicate9 ?x - type3 ?y - type1)
    (predicate10 ?x - type1)
    (predicate11 ?x - type5 ?y - type2)
    (predicate12 ?x - type5 ?y - type5)
    (predicate2 ?x - type4)
  )
  
  (:action action1
    :parameters (?r - type3 ?from - type1 ?to - type1)
    :precondition (and (predicate9 ?r ?from) (predicate6 ?from ?to))
    :effect (and (not (predicate9 ?r ?from)) (predicate9 ?r ?to))
  )
  
  (:action action2
    :parameters (?k - type4 ?c - type5 ?r - type3 ?l - type1)
    :precondition (and (predicate5 ?k ?l) (predicate9 ?r ?l) (predicate7 ?r) (predicate2 ?k))
    :effect (and (predicate4 ?c ?r))
  )
  
  (:action action3
    :parameters (?k - type4 ?c - type5 ?r - type3 ?l - type1)
    :precondition (and (predicate5 ?k ?l) (predicate9 ?r ?l) (predicate4 ?c ?r))
    :effect (and (not (predicate4 ?c ?r)))
  )
  
  (:action action4
    :parameters (?k - type4 ?c1 - type5 ?p - type2 ?c2 - type5 ?l - type1)
    :precondition (and (predicate5 ?k ?l) (predicate1 ?p ?l) (predicate11 ?c1 ?p) (predicate12 ?c1 ?c2))
    :effect (and (not (predicate1 ?p ?l)) (predicate1 ?p ?l))
  )
  
  (:action action5
    :parameters (?k - type4 ?c1 - type5 ?p - type2 ?c2 - type5 ?l - type1)
    :precondition (and (predicate5 ?k ?l) (predicate1 ?p ?l) (predicate11 ?c1 ?p) (predicate12 ?c1 ?c2))
    :effect (and (not (predicate1 ?p ?l)) (predicate1 ?p ?l))
  )
)
```