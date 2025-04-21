```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object - driver1
    driver1 - object
    driver2 - object
    truck1 - object
    truck2 - object
    package1 - object
    package2 - object
    s0 - object
    s1 - object
    s2 - object
    p1-0 - object
    p1-2 - object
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
    (OBJ ?o - object)
    (TRUCK ?o - object)
    (LOCATION ?o - object)
    (DRIVER ?o - object)
    (at ?o1 - object ?o2 - object)
    (link ?o1 - object ?o2 - object)
    (path ?o1 - object ?o2 - object)
    (empty ?o - object)
  )
  (:action LOAD-TRUCK
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (at ?o2 ?o3) (OBJ ?o1))
    :effect (and (not (at ?o2 ?o3)) (at ?o1 ?o3))
  )
  (:action UNLOAD-TRUCK
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (at ?o2 ?o3) (OBJ ?o1))
    :effect (and (not (at ?o2 ?o3)) (at ?o1 ?o3))
  )
  (:action BOARD-TRUCK
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (at ?o2 ?o3) (DRIVER ?o1))
    :effect (and (not (at ?o2 ?o3)) (at ?o1 ?o3))
  )
  (:action DISEMBARK-TRUCK
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (at ?o2 ?o3) (DRIVER ?o1))
    :effect (and (not (at ?o2 ?o3)) (at ?o1 ?o3))
  )
  (:action DRIVE-TRUCK
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object)
    :precondition (and (at ?o2 ?o3) (at ?o4 ?o2))
    :effect (and (not (at ?o2 ?o3)) (at ?o2 ?o1) (at ?o4 ?o1))
  )
  (:action WALK
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (path ?o2 ?o3) (at ?o1 ?o2))
    :effect (and (not (at ?o1 ?o2)) (at ?o1 ?o3))
  )
)
```