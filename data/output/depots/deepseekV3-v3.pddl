(define (domain depots)
  (:requirements :strips :typing)
  (:types
    Depot Distributor - Place
    Truck Hoist - Agent
    Pallet Crate - Container
    Place Agent Container - Object
  )
  (:predicates
    (at ?x - Object ?y - Place)
    (on ?x - Crate ?y - Container)
    (in ?x - Crate ?y - Truck)
    (lifting ?h - Hoist ?c - Crate)
    (available ?h - Hoist)
    (clear ?x - Container)
  )
  (:action drive
    :parameters (?t - Truck ?from - Place ?to - Place)
    :precondition (and (at ?t ?from))
    :effect (and (at ?t ?to) (not (at ?t ?from)))
  )
  (:action lift
    :parameters (?h - Hoist ?c - Crate ?p - Container ?pl - Place)
    :precondition (and (at ?h ?pl) (at ?c ?pl) (on ?c ?p) (clear ?c) (available ?h))
    :effect (and (lifting ?h ?c) (not (on ?c ?p)) (not (clear ?c)) (clear ?p) (not (available ?h)))
  )
  (:action drop
    :parameters (?h - Hoist ?c - Crate ?p - Container ?pl - Place)
    :precondition (and (at ?h ?pl) (lifting ?h ?c) (clear ?p))
    :effect (and (available ?h) (on ?c ?p) (clear ?c) (not (lifting ?h ?c)) (not (clear ?p)))
  )
  (:action load
    :parameters (?h - Hoist ?c - Crate ?t - Truck ?pl - Place)
    :precondition (and (at ?h ?pl) (at ?t ?pl) (lifting ?h ?c))
    :effect (and (in ?c ?t) (available ?h) (not (lifting ?h ?c)) (clear ?c))
  )
  (:action unload
    :parameters (?h - Hoist ?c - Crate ?t - Truck ?pl - Place)
    :precondition (and (at ?h ?pl) (at ?t ?pl) (in ?c ?t) (available ?h))
    :effect (and (lifting ?h ?c) (not (in ?c ?t)) (not (available ?h)))
  )
)