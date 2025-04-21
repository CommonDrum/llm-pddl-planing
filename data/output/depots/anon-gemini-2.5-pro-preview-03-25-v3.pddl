```pddl
(define (domain domain_name)
  (:requirements :strips :typing)

  (:types
    hoist location crate pallet container - object 
  )

  (:predicates
    (at ?x - (either hoist pallet crate container) ?l - location) ; object x is at location l
    (on ?obj1 - container ?obj2 - (either pallet container crate)) ; container obj1 is on obj2
    (clear ?x - (either pallet container crate)) ; pallet/container/crate x is clear (nothing on it)
    (available ?h - hoist) ; hoist h is available (not lifting)
    (lifting ?h - hoist ?c - container) ; hoist h is lifting container c
  )

  (:action MOVE-CRATE ; Corresponds to action1
    :parameters (?k - crate ?l1 - location ?l2 - location)
    :precondition (and 
      (at ?k ?l1) 
      (clear ?k) ; Assuming crates must be clear to be moved
    )
    :effect (and 
      (not (at ?k ?l1)) 
      (at ?k ?l2)
    )
  )

  (:action LIFT-CONTAINER-FROM-PALLET ; Corresponds to action2 when obj2 is a pallet
    :parameters (?h - hoist ?c - container ?p - pallet ?l - location)
    :precondition (and 
      (at ?h ?l) 
      (available ?h) 
      (at ?c ?l) 
      (at ?p ?l) ; Pallet must be at the same location
      (on ?c ?p) 
      (clear ?c)
    )
    :effect (and 
      (not (available ?h)) 
      (not (at ?c ?l)) 
      (not (on ?c ?p)) 
      (not (clear ?c)) 
      (lifting ?h ?c) 
      (clear ?p)
    )
  )
  
  (:action LIFT-CONTAINER-FROM-CONTAINER ; Corresponds to action2 when obj2 is a container
    :parameters (?h - hoist ?c1 - container ?c2 - container ?l - location)
    :precondition (and 
      (at ?h ?l) 
      (available ?h) 
      (at ?c1 ?l) 
      ; (at ?c2 ?l) ; Implicit via (on c1 c2) and (at c1 l)
      (on ?c1 ?c2) 
      (clear ?c1)
    )
    :effect (and 
      (not (available ?h)) 
      (not (at ?c1 ?l)) 
      (not (on ?c1 ?c2)) 
      (not (clear ?c1)) 
      (lifting ?h ?c1) 
      (clear ?c2)
    )
  )

  (:action DROP-CONTAINER-ON-PALLET ; Corresponds to action3 when obj2 is a pallet
    :parameters (?h - hoist ?c - container ?p - pallet ?l - location)
    :precondition (and 
      (lifting ?h ?c) 
      (at ?h ?l) 
      (at ?p ?l) 
      (clear ?p)
    )
    :effect (and 
      (not (lifting ?h ?c)) 
      (not (clear ?p)) 
      (available ?h) 
      (at ?c ?l) 
      (on ?c ?p) 
      (clear ?c)
    )
  )
  
  (:action DROP-CONTAINER-ON-CONTAINER ; Corresponds to action3 when obj2 is a container
    :parameters (?h - hoist ?c1 - container ?c2 - container ?l - location)
    :precondition (and 
      (lifting ?h ?c1) 
      (at ?h ?l) 
      (at ?c2 ?l) 
      (clear ?c2)
    )
    :effect (and 
      (not (lifting ?h ?c1)) 
      (not (clear ?c2)) 
      (available ?h) 
      (at ?c1 ?l) 
      (on ?c1 ?c2) 
      (clear ?c1)
    )
  )

  (:action DROP-CONTAINER-ON-CRATE ; Corresponds to action4
    :parameters (?h - hoist ?c - container ?k - crate ?l - location)
    :precondition (and 
      (lifting ?h ?c) 
      (at ?h ?l) 
      (at ?k ?l) 
      (clear ?k)
    )
    :effect (and 
      (not (lifting ?h ?c)) 
      (not (clear ?k)) 
      (available ?h) 
      (at ?c ?l) 
      (on ?c ?k) 
      (clear ?c)
    )
  )

  (:action LIFT-CONTAINER-FROM-CRATE ; Corresponds to action5
    :parameters (?h - hoist ?c - container ?k - crate ?l - location)
    :precondition (and 
      (at ?h ?l) 
      (available ?h) 
      (at ?c ?l) 
      (on ?c ?k) 
      (clear ?c)
    )
    :effect (and 
      (not (available ?h)) 
      (not (at ?c ?l)) 
      (not (on ?c ?k)) 
      (not (clear ?c)) 
      (lifting ?h ?c) 
      (clear ?k)
    )
  )
  
)
```