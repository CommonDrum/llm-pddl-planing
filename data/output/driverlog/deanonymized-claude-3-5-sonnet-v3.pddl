(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object
  )

  (:predicates
    (OBJ ?obj1)
    (TRUCK ?obj1)
    (LOCATION ?obj1)
    (DRIVER ?obj1)
    (at ?obj1 ?obj2)
    (link ?obj1 ?obj2)
    (path ?obj1 ?obj2)
    (empty ?obj1)
  )

  (:action LOAD-TRUCK
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (OBJ ?obj1)
      (LOCATION ?obj3)
    )
    :effect (and)
  )

  (:action UNLOAD-TRUCK
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (LOCATION ?obj3)
    )
    :effect (and)
  )

  (:action BOARD-TRUCK
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (DRIVER ?obj1)
      (LOCATION ?obj3)
    )
    :effect (and)
  )

  (:action DISEMBARK-TRUCK
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (LOCATION ?obj3)
    )
    :effect (and)
  )

  (:action DRIVE-TRUCK
    :parameters (?obj1 ?obj2 ?obj3 ?obj4)
    :precondition (and
      (LOCATION ?obj2)
      (LOCATION ?obj3)
    )
    :effect (and)
  )

  (:action WALK
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (DRIVER ?obj1)
      (LOCATION ?obj2)
      (LOCATION ?obj3)
      (or
        (link ?obj2 ?obj3)
        (path ?obj2 ?obj3)
      )
    )
    :effect (and)
  )
)