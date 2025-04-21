```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object - object1
    object1 - object
    object2 - object
    object3 - object
    object4 - object
    object5 - object
    object6 - object
    object7 - object
    object8 - object
    object9 - object
    object10 - object
    object11 - object
    package3 - object
    package4 - object
    package5 - object
    package6 - object
    package7 - object
    driver3 - object
    truck3 - object
    s3 - object
    s4 - object
    s5 - object
    s6 - object
    s7 - object
    s8 - object
    s9 - object
    p0-1 - object
    p0-2 - object
    p2-0 - object
    p2-1 - object
    p2-3 - object
    p2-7 - object
    p3-7 - object
    p4-0 - object
    p6-8 - object
    p7-1 - object
    p7-9 - object
    p11-4 - object
    object80 - object
    object81 - object
  )
  (:predicates
    (predicate1 ?o - object)
    (predicate2 ?o - object)
    (predicate3 ?o - object)
    (predicate4 ?o - object)
    (predicate5 ?o1 - object ?o2 - object)
    (predicate8 ?o1 - object ?o2 - object)
    (predicate9 ?o1 - object ?o2 - object)
    (predicate10 ?o - object)
  )
  (:action action1
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate5 ?o2 ?o3) (predicate1 ?o1))
    :effect (and (not (predicate5 ?o2 ?o3)) (predicate5 ?o1 ?o3))
  )
  (:action action2
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate5 ?o2 ?o3) (predicate1 ?o1))
    :effect (and (not (predicate5 ?o2 ?o3)) (predicate5 ?o1 ?o3))
  )
  (:action action3
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate5 ?o2 ?o3) (predicate4 ?o1))
    :effect (and (not (predicate5 ?o2 ?o3)) (predicate5 ?o1 ?o3))
  )
  (:action action4
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate5 ?o2 ?o3) (predicate4 ?o1))
    :effect (and (not (predicate5 ?o2 ?o3)) (predicate5 ?o1 ?o3))
  )
  (:action action5
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object)
    :precondition (and (predicate5 ?o2 ?o3) (predicate5 ?o4 ?o2))
    :effect (and (not (predicate5 ?o2 ?o3)) (predicate5 ?o2 ?o1) (predicate5 ?o4 ?o1))
  )
  (:action action6
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate9 ?o2 ?o3) (predicate5 ?o1 ?o2))
    :effect (and (not (predicate5 ?o1 ?o2)) (predicate5 ?o1 ?o3))
  )
)
```