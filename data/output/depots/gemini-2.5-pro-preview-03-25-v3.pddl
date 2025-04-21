```pddl
(define (domain depots)
  (:requirements :typing)

  (:types
    place - object
    depot distributor - place
    item - object
    truck hoist surface - item
    pallet crate - surface
  )

  (:predicates
    (at ?x - item ?p - place)          ; Item x (truck, hoist, pallet, crate) is at place p
    (on ?c1 - crate ?s - surface)     ; Crate c1 is on surface s (pallet or crate)
    (in ?c - crate ?t - truck)        ; Crate c is in truck t
    (lifting ?h - hoist ?c - crate)   ; Hoist h is lifting crate c
    (available ?h - hoist)            ; Hoist h is available (not lifting)
    (clear ?s - surface)              ; Surface s (pallet or crate) has nothing on it
  )

  (:action Drive
    :parameters (?t - truck ?loc-from - place ?loc-to - place)
    :precondition (and
      (at ?t ?loc-from)
    )
    :effect (and
      (not (at ?t ?loc-from))
      (at ?t ?loc-to)
    )
  )

  (:action Lift
    :parameters (?h - hoist ?c - crate ?s - surface ?p - place)
    :precondition (and
      (at ?h ?p)        ; Hoist is at the place
      (available ?h)    ; Hoist is free
      (at ?c ?p)        ; Crate is at the place (on a surface)
      (on ?c ?s)        ; Crate is on surface s
      (clear ?c)        ; Crate is clear (nothing on top of it)
    )
    :effect (and
      (not (at ?c ?p))    ; Crate is no longer directly at the place
      (not (available ?h)); Hoist is now busy
      (not (on ?c ?s))    ; Crate is no longer on surface s
      (not (clear ?c))    ; Crate is being held, so not clear
      (lifting ?h ?c)   ; Hoist is now lifting the crate
      (clear ?s)        ; Surface s is now clear
    )
  )

  (:action Drop
    :parameters (?h - hoist ?c - crate ?s - surface ?p - place)
    :precondition (and
      (at ?h ?p)        ; Hoist is at the place
      (at ?s ?p)        ; Surface s is at the place
      (clear ?s)        ; Surface s is clear to drop onto
      (lifting ?h ?c)   ; Hoist is lifting crate c
    )
    :effect (and
      (not (lifting ?h ?c)) ; Hoist is no longer lifting
      (not (clear ?s))    ; Surface s is no longer clear
      (available ?h)    ; Hoist is now available
      (at ?c ?p)        ; Crate is now at the place
      (clear ?c)        ; Crate is now clear
      (on ?c ?s)        ; Crate is now on surface s
    )
  )

  (:action Load
    :parameters (?h - hoist ?c - crate ?t - truck ?p - place)
    :precondition (and
      (at ?h ?p)        ; Hoist is at the place
      (at ?t ?p)        ; Truck is at the place
      (lifting ?h ?c)   ; Hoist is lifting crate c
    )
    :effect (and
      (not (lifting ?h ?c)) ; Hoist is no longer lifting
      (available ?h)    ; Hoist is available again
      (in ?c ?t)        ; Crate is now in the truck
    )
  )

  (:action Unload
    :parameters (?h - hoist ?c - crate ?t - truck ?p - place)
    :precondition (and
      (at ?h ?p)        ; Hoist is at the place
      (at ?t ?p)        ; Truck is at the place
      (available ?h)    ; Hoist must be available to start unloading
      (in ?c ?t)        ; Crate must be in the truck
    )
    :effect (and
      (not (in ?c ?t))    ; Crate is no longer in the truck
      (not (available ?h)); Hoist is now busy lifting
      (lifting ?h ?c)   ; Hoist is now lifting the crate
      ; Note: (at ?c ?p) is not asserted here; the crate is held by the hoist
    )
  )
)
```